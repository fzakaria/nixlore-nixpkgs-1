From: "pyluyten" <pyluyten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NGINX: Add RATE LIMITING
Date: Fri, 28 Mar 2025 08:04:50 +0000
Message-ID: <393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393921
X-GitHub-Login: pyluyten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I hope this bug report is fine, sorry if I missed something... new here...

Nginx has an option "to limit the amount of HTTP requests a user can make in a given period of time". 
To add this setup, there are two directives as documented in https://docs.nginx.com/nginx/admin-guide/security-controls/controlling-access-proxied-http/

1. One directive in http block, eg 

`limit_conn_zone $binary_remote_addr zone=addr:10m;`

2. On directive in http, server or location, eg

    ` limit_conn addr 1;`

Regarding limit_conn,at least in my case I was integrate inside nixos configuration thansk to  "VirtualHosts.extraConfig" . Regarding limig_conn_zone I cannot find a way to add this directive, I would need to use httpConfig option but then I renunce to all declarative config which would be a pity.

### Steps to reproduce

* Try to add httpCondig "limit_req_zone"
* This config is exclusive with all other nginx pacakge options, so it is not suitable.


### Expected behaviour

Add option nginx.limit_req_zone, nginx.limit_req ,  virtualHosts.limit_req

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.715908.7105ae395770`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(luyten): `"nixos-24.11"`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393921
