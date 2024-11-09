From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS externalPlugins: ordering of `plugin.cfg`
Date: Sat, 09 Nov 2024 22:22:15 +0000
Message-ID: <354869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354869
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `externalPlugin` for `pkgs.coredns`, the plugins you specify will be added to the bottom of the `plugin.cfg` file. The ordering of the contents of that file is [very important](https://github.com/coredns/coredns/blob/387f34db9a4f6fefd4a6b54884772ccd4fc059e7/plugin.cfg#L3-L5).

I've experienced this myself when trying to set up https://github.com/relekang/coredns-blocklist. From what I understand the `blocklist` plugin needs to be above the `forward` plugin so that the blocklist applies before CoreDNS tries to forward the request to an upstream DNS server.

Here's another example of someone is experiencing something similar: https://discourse.nixos.org/t/coredns-externalplugins-built-success-with-error-in-run-time/54724

### Steps To Reproduce

Assuming you have the following in place:

`coredns.nix`:
```nix
{pkgs, ...}:
pkgs.coredns.override {
  externalPlugins = [
    {
      name = "blocklist";
      repo = "github.com/relekang/coredns-blocklist";
      version = "v1.12.0";
    }
  ];
  vendorHash = "sha256-MuGsozHqZ0AdrRFxXFIZe9p2YVdFJlBnQyu8rUFtgiQ=";
}
```
`Corefile`:
```
. {
  blocklist blocklist.txt
  forward . 8.8.8.8
}
```
`blocklist.txt`:
```
example.com
```
When you run `coredns` and query for `example.com` you get the actual IP of `example.com`. So it's not actually blocked.

### Expected behavior

I would expect to be able to define my plugin with some instructions for ordering. Something like this:
```nix
{pkgs, ...}:
pkgs.coredns.override {
  externalPlugins = [
    {
      name = "blocklist";
      repo = "github.com/relekang/coredns-blocklist";
      version = "v1.12.0";
      before = ["forward"];
    }
  ];
  vendorHash = "sha256-MuGsozHqZ0AdrRFxXFIZe9p2YVdFJlBnQyu8rUFtgiQ=";
}
```
This would insert `blocklist:...` before the `forward:forward` line in `plugin.cfg`. In theory, this should make the example above work as expected (NXDOMAIN response for `example.com`).

It might also be useful to allow users to specify `after = ...` as well as `before = ...`. I have a feeling that there are plenty of cases where this matters as well.

### Additional Context

I've hit this issue while working on my homelab here: https://github.com/dotboris/homelab/pull/6

### Notify maintainers

@rushmorem @rtreffer @DeltaEvo

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.7`
 - channels(root): `""`
 - channels(dotboris): `"nixpkgs"`
 - nixpkgs: `/home/dotboris/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354869
