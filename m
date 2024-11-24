From: "michael-berg" <michael-berg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hickory-dns (trust-dns) zones.stores not supported
Date: Sun, 24 Nov 2024 21:54:46 +0000
Message-ID: <358821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358821
X-GitHub-Login: michael-berg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The Nix options for hickory-dns (trust-dns) currently only support `file`-based zones (used with `type = "Primary"` or `type = "Secondary"`). When trying to specify `type = "Forward"` or `type = "Hint"` zones which require a `zones.stores` section, `nixos-rebuild` fails with the error message `The option [...].hickory-dns.settings.zones."[definition 1-entry 5]".stores does not exist`.

## Steps To Reproduce

The following minimal Nix config will produce the error:
~~~
services.hickory-dns = {
  enable = true;
  settings = {
    listen_addrs_ipv4 = [ "0.0.0.0" ];
    listen_addrs_ipv6 = [ "::" ];
    zones = [
      {
        zone = ".";
        zone_type = "Forward";
        stores = {
           type = "forward";
           name_servers = [
            { socket_addr = "9.9.9.9:53"; protocol = "udp"; }
            { socket_addr = "9.9.9.9:53"; protocol = "tcp"; }
          ];
        };
      }
    ];
  };
};
~~~

Steps to reproduce the behavior:

1. Add the above configuration for hickory-dns to `configuration.nix`.
2. Run `nixos-rebuild build`, which will fail with an error message about `stores` not being supported.

## Expected behavior

Running `nixos-rebuild build` should succeed and should generate a `/nix/store/...-hickory.dns.toml` file that includes:
~~~
...
[[zones]]
zone = "."
zone_type = "Forward"

[[zones.stores]]
type = "forward"

[[zones.stores.name_servers]]
socket_addr = "9.9.9.9:53"
protocol = "udp"

[[zones.stores.name_servers]]
socket_addr = "9.9.9.9:53"
protocol = "tcp"
~~~

The generated `/nix/store/...-hickory.dns.toml` should not include an automatic `file = ...` based on the `zone` option for the `stores` zones. No `file` should be specified for forward or recursor zones.

## Additional context

In the hickory-dns git repo test-data, [example_forwarder.toml](https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/example_forwarder.toml) and [example_recursor.toml](https://github.com/hickory-dns/hickory-dns/blob/main/tests/test-data/test_configs/example_recursor.toml) contain additional examples of what settings should be supported for forwarder or recursor configurations.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11beta708443.057f63b6dc1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@colinsane

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358821
