From: "sbrow" <sbrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Sun, 11 Oct 2026 19:00:10 +0000
Message-ID: <416320.c6112549496@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-6112549496
X-GitHub-Login: sbrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FabianRig did not work, I'm afraid :/

Steps taken:
1. removed techitium config
2. rebuilt os
3. `sudo rm -rf /var/log/technitium /var/cache/technitium /var/lib/technitium`
4. `sudo nix store gc`
5. changed nix config to the requested settings (see below)
6. Rebuilt system.
7. Unhappy logs (see below)

```nix
{
  # https://github.com/NixOS/nixpkgs/issues/416320
  systemd.services.technitium-dns-server.serviceConfig ={
    /*
    DynamicUser = true;

    StateDirectory = lib.mkForce "technitium";
    LogsDirectory = lib.mkForce "technitium";
    CacheDirectory = lib.mkForce "technitium";

    WorkingDirectory = "/var/lib/technitium"; # lib.mkForce null;
    ReadWritePaths = "/var/lib/technitium /var/log/technitium /var/cache/technitium";

    BindPaths = lib.mkForce null;
    */
    ReadWritePaths = [  
      "%S/technitium-dns-server"
      "%L/technitium"
    ];
  };

  services.technitium-dns-server = {
    enable = true;
    openFirewall = true;

    firewallTCPPorts = [
      # Default
      53
      5380
      53443

      # extra
      # 443
      853
    ];

    firewallUDPPorts = [
      53
    ];
  };
};
 ```

```bash
journalctl -fu technitium-dns-server
Oct 11 14:58:16 fw (technitium-dns-server)[329574]: technitium-dns-server.service: Failed to set up mount namespacing: /var/log/technitium: No such file or directory
Oct 11 14:58:16 fw (technitium-dns-server)[329574]: technitium-dns-server.service: Failed at step NAMESPACE spawning /nix/store/z0ar8sclll6r27vn6svgq1x6zrjhxrmx-technitium-dns-server-15.2.0/bin/technitium-dns-server: No such file or directory
Oct 11 14:58:16 fw systemd[1]: technitium-dns-server.service: Main process exited, code=exited, status=226/NAMESPACE
Oct 11 14:58:16 fw systemd[1]: technitium-dns-server.service: Failed with result 'exit-code'.
Oct 11 14:58:26 fw systemd[1]: technitium-dns-server.service: Scheduled restart job, restart counter is at 1.
Oct 11 14:58:26 fw systemd[1]: Started Technitium DNS Server.
Oct 11 14:58:26 fw (technitium-dns-server)[330196]: technitium-dns-server.service: Failed to set up mount namespacing: /var/log/technitium: No such file or directory
Oct 11 14:58:26 fw (technitium-dns-server)[330196]: technitium-dns-server.service: Failed at step NAMESPACE spawning /nix/store/z0ar8sclll6r27vn6svgq1x6zrjhxrmx-technitium-dns-server-15.2.0/bin/technitium-dns-server: No such file or directory
Oct 11 14:58:26 fw systemd[1]: technitium-dns-server.service: Main process exited, code=exited, status=226/NAMESPACE
Oct 11 14:58:26 fw systemd[1]: technitium-dns-server.service: Failed with result 'exit-code'.
