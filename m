From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/freshrss: webserver "none" generates attribute 'none' missing
Date: Fri, 31 Jan 2025 17:09:14 +0000
Message-ID: <378319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378319
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I just did a `nix flake update` and the latest version of `services.freshrss` has a new attribute called `webserver`. According to the documentation and the [source code](https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/nixos/modules/services/web-apps/freshrss.nix#L134), the attribute is of type enum which can be "nginx", "caddy" or "none".

But on setting it to none, it generates the error in the log output section.

I tried to look at the source code on [line 6 of freshrss.nix](https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/nixos/modules/services/web-apps/freshrss.nix#L6):

```nix
  webserver = config.services.${cfg.webserver};
```

and I guess when `webserver` is set to "none", it tries to assign `config.services.none` which doesn't match any service.

### Steps to reproduce

The snippet below with the latest nixpkgs should reproduce the error.

```nix
  services.freshrss = {
    enable = true;
    virtualHost = "none";
    webserver = "none";
    authType = "none";
    baseUrl = "http://192.168.4.36";
  };
```

### Expected behaviour

To either not have "none" available as an option, or to have it available but not crash.

### Screenshots

_No response_

### Relevant log output

```console
… while evaluating definitions from `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source/nixos/modules/services/web-apps/freshrss.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'none' missing
       at /nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source/nixos/modules/services/web-apps/freshrss.nix:6:15:
            5|   cfg = config.services.freshrss;
            6|   webserver = config.services.${cfg.webserver};
             |               ^
            7|
       Did you mean one of gnome, honk or n8n?
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

### Notify maintainers

@etu @Stunkymonkey @mattchrist 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378319
