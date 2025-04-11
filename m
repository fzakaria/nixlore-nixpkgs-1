From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stunnel: No way to specify SNI configurations for servers
Date: Fri, 11 Apr 2025 00:10:49 +0000
Message-ID: <397835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397835
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

See [here](https://www.stunnel.org/pipermail/stunnel-users/2016-November/005651.html) for an example of an SNI server configuration with stunnel.  Note that the SNI entries do not have an "accept" entry, but the [nixos module](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/networking/stunnel.nix#L193) enforces an "accept" entry, making it not possible to specify one.

I believe any service entry should have exactly one of "accept" or "sni" but I'm not 100% sure how to assert for that in the module.


### Steps to reproduce

Attempt to build a configuration containing:

```
services.stunnel.servers.foo = {
    sni = "example.org";
    connect = 8080;
    cert = "/run/certs/mycert.pem";
};
```

### Expected behaviour

It should generate a [foo] entry in the configuration

### Screenshots

```
error:
       … while calling the 'head' builtin
         at /nix/store/szpwkdrxwjkd3hwi8cqviscfdgg2jzz5-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/szpwkdrxwjkd3hwi8cqviscfdgg2jzz5-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/szpwkdrxwjkd3hwi8cqviscfdgg2jzz5-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - stunnel: "foo" server configuration - Field accept is required.
aidenn@mutsumi ~/nixos $ 
```

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.20250330.7ffe0ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(aidenn): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/szpwkdrxwjkd3hwi8cqviscfdgg2jzz5-source`

### Notify maintainers

@lschuermann 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397835
