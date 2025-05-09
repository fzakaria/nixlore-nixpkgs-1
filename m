From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Add hairpin functionality for dmz host
Date: Fri, 09 May 2025 19:43:36 +0000
Message-ID: <315974.c2867725047@nixpkgs.nixlore.dev>
In-Reply-To: <315974@nixpkgs.nixlore.dev>
References: <315974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315974#issuecomment-2867725047
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we try to add a iptables implementation? Suggestions?

I needed NAT hairpinning with iptables and wrote the below NixOS module. I'm not a a networking expert, so I never dared to submit it as a PR :smile:

NixOS module for iptables NAT hairpin
```nix
# NixOS only supports NAT hairpinning with static IP addresses
# (networking.nat.forwardPorts.*.loopbackIPs). This is a dynamic variant that
# monitors the IP address of the external/WAN interface and updates the
# firewall rule on changes.

{ config, pkgs, lib, ... }:

let
  cfg = config.local.services.nat-hairpin;
  enableNatHairpin = cfg.enable && config.networking.nat.forwardPorts != [];
in
{
  options.local.services.nat-hairpin = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Enable NAT hairpinning for networking.nat.forwardPorts, with dynamically updated iptables rules.
      '';
    };
    externalInterface = lib.mkOption {
      type = lib.types.str;
      description = ''
        Name of the WAN / external interface to monitor the IPv4 address of,
        for updating iptables.
      '';
    };
  };

  config = lib.mkIf cfg.enable {

    networking.firewall.extraCommands = lib.mkBefore ''
      # Part of the NAT hairpinning setup.
      create_chain_if_not_exists() {
          local chain=$1
          iptables -w -t nat -n -L $chain &>/dev/null || iptables -w -t nat -N $chain
      }
      create_chain_if_not_exists hairpin-out
      create_chain_if_not_exists hairpin-pre
      create_chain_if_not_exists hairpin-post
      iptables -w -t nat -I OUTPUT -j hairpin-out
      iptables -w -t nat -I PREROUTING -j hairpin-pre
      iptables -w -t nat -I POSTROUTING -j hairpin-post
    '';

    networking.firewall.extraStopCommands = ''
      iptables -w -t nat -D OUTPUT -j hairpin-out || true
      iptables -w -t nat -D PREROUTING -j hairpin-pre || true
      iptables -w -t nat -D POSTROUTING -j hairpin-post || true
    '';

    systemd.services.nat-hairpin = {
      enable = enableNatHairpin;
      wantedBy = [ "multi-user.target" ];
      after = [ "firewall.service" ];
      path = with pkgs; [
        iproute2
        iptables
        jq
      ];
      script = ''
        set -euo pipefail

        get_ipaddr()
        {
            ip -json addr show dev "$1" | jq -r '.[]|.addr_info|.[]|select(.family == "inet")|.local'
        }

        prev_ext_ipaddr=
        while true; do
            ext_ipaddr=$(get_ipaddr ${cfg.externalInterface})
            if [ "$ext_ipaddr" != "" ] && [ "$ext_ipaddr" != "$prev_ext_ipaddr" ]; then
                echo "New IPv4 address for interface ${cfg.externalInterface}: $ext_ipaddr (was: $prev_ext_ipaddr)"
                prev_ext_ipaddr="$ext_ipaddr"

                echo "Updating NAT hairpin iptables rules"
                # For idempotence, flush the tables first.
                iptables -w -t nat -F hairpin-out
                iptables -w -t nat -F hairpin-pre
                iptables -w -t nat -F hairpin-post

                # The following Nix code block is based on nixos/modules/services/networking/nat-iptables.nix.
                ${lib.concatMapStrings (fwd:
                  let
                    p = toString fwd.sourcePort;
                    isIPv6 = ip: builtins.length (lib.splitString ":" ip) > 2;
                    matchIP          = if isIPv6 fwd.destination then "[[]([0-9a-fA-F:]+)[]]" else "([0-9.]+)";
                    m                = builtins.match "${matchIP}:([0-9-]+)" fwd.destination;
                    destinationIP    = if m == null then throw "bad ip:ports `${fwd.destination}'" else lib.elemAt m 0;
                    destinationPorts = if m == null then throw "bad ip:ports `${fwd.destination}'" else builtins.replaceStrings ["-"] [":"] (lib.elemAt m 1);
                  in ''
                    # Allow connections to $ext_ipaddr:$p from the host itself
                    iptables -w -t nat -A hairpin-out \
                        -d "$ext_ipaddr" -p tcp --dport "${p}" \
                        -j DNAT --to-destination "${fwd.destination}"

                    # Allow connections to $ext_ipaddr:$p from other hosts behind NAT
                    iptables -w -t nat -A hairpin-pre \
                        -d "$ext_ipaddr" -p tcp --dport "${p}" \
                        -j DNAT --to-destination "${fwd.destination}"

                    ${lib.concatMapStrings (iface: ''
                      # If conditions match, rewrite the packet source ipaddr
                      # to be that of the egress interface (MASQUERADE).
                      iptables -w -t nat -A hairpin-post \
                        -i '${iface}' \
                        -d "${destinationIP}" -p "${fwd.proto}" \
                        --dport "${destinationPorts}" \
                        -j MASQUERADE
                    '') config.networking.nat.internalInterfaces}
                  ''
                ) config.networking.nat.forwardPorts}
            fi
            sleep 1m
        done
      '';
      # Disable in NixOS VM tests, where the interface doesn't exist and the service fails.
      unitConfig.ConditionVirtualization = "!vm";
    };
  };
}
```
