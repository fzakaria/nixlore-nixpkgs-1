From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall configuration within a network namespace
Date: Thu, 09 Jan 2025 15:58:32 +0000
Message-ID: <372414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372414
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Currently, it seems that it's not possible to configure the firewall (neither `networking.firewall` nor `networking.nftables`) for a network namespace, which can be created with iproute2, to provide proper isolation (e.g., for a systemd nspawn container).

We should rewrite the firewall modules to enable the configuration of firewalls for network namespaces.

From what I see in the documentation there's no specific way to configure network namespaces, so we just need to prepend `ip netns exec <name>` to the executed commands. See also:
https://serverfault.com/questions/1108464/how-to-set-a-firewall-between-two-network-namespaces

I'm using [ifstate](https://codeberg.org/m4rc3l/ifstate.nix/) as network implementation to create these declaraive.
Ifstate's documentation contains an example to isolate the physical interfaces into the netns outside, see: https://ifstate.net/examples/wireguard-netns.html
You can simply create a system configuration which adds the interface to the network namespace. Just make sure to add the services you need to access from this network inside this network namespace (in this example I included ssh):
```nix
{
  networking.ifstate = {
    enable = true;
    settings = {
      namespaces.outside = {
        interfaces = [
          {
            name = "eth0";
            addresses = [ "192.0.2.10/24" ];
            link = {
              state = "up";
              kind = "physical";
              address = "<mac-address-of-the-interface>";
            };
          }
        ];
        routing.routes = [
          {
            to = "0.0.0.0/0";
            via = "192.0.2.1";
          }
        ];
      };
    };
  };
  systemd.services.sshd.serviceConfig.NetworkNamespacePath = "/var/run/netns/outside";
}
```
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372414
