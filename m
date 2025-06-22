From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: doesn't match all ipv6 by default
Date: Sun, 22 Jun 2025 03:44:30 +0000
Message-ID: <418900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418900
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I noticed the following in the generated nginx config:

```
   31      server {
   30          listen 0.0.0.0:443 ssl ;
   29          listen [::0]:443 ssl ;
```

It seems to me that this should be

```
   31      server {
   30          listen 0.0.0.0:443 ssl ;
   29          listen [::]:443 ssl ;
```

where we listen on all ipv6 addresses (`[::]`) instead of just ones where the last block is zero `([::0]`).

I am running nginx on a server and connecting over tailscale. My tailscale ipv6 address does not end with all zeroes. I observe the following:

1. A request comes in from a non-matching ipv6 address,
2. it doesn't match any `listen` blocks, so
3. it defaults to the first (and wrong) server.

I then confirmed that this is the issue by setting `listenAddresses = ["0.0.0.0" "[::]"];` on all virtualHosts, at which point things worked properly.

This is not expected behavior. When I configure a virtualHost I expect it to match the `Host` header regardless of the IP address the request originates from.

The suspect lines are from `services.nginx.defaultListenAddresses`:

https://github.com/NixOS/nixpkgs/blob/b2485d56967598da068b5a6946dadda8bfcbcd37/nixos/modules/services/web-servers/nginx/default.nix#L728-L731

### Steps to reproduce

1. Configure any two nginx servers
2. Make requests to both from an ipv6 address not ending in 0
3. Only one will ever be returned, despite theoretically matching the `server_name` of the other

### Expected behaviour

`server_name` matching should be independent of source IP address.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.30-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`
```

### Notify maintainers

@Ma27 @SuperSandro2000 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418900
