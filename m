From: "catleeball" <catleeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsyncd fails to parse auth users list / example incorrect
Date: Fri, 07 Jun 2024 01:14:49 +0000
Message-ID: <317875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317875
X-GitHub-Login: catleeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Setting "auth users" as specified by the [example](https://github.com/NixOS/nixpkgs/blob/0b8e7a1ae5a94da2e1ee3f3030a32020f6254105/nixos/modules/services/network-filesystems/rsyncd.nix#L24) in the documentation fails at build time.


### Steps To Reproduce

Steps to reproduce the behavior:

1. In NixOS, add the example from the docs to your `/etc/nixos/configuration.nix`

```nix
services.rsyncd = {
    enable = true;
    settings = {
      global = {
        uid = "nobody";
        gid = "nobody";
        "use chroot" = true;
        "max connections" = 4;
      };
      ftp = {
        path = "/var/ftp/./pub";
        comment = "whole ftp area";
      };
      cvs = {
        path = "/data/cvs";
        comment = "CVS repository (requires authentication)";
        "auth users" = [ "tridge" "susan" ];
        "secrets file" = "/etc/rsyncd.secrets";
      };
};
```

2. Run `nixos-rebuild switch`
3. Get the following error:

```console
unpacking channels...
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: A definition for option `services.rsyncd.settings.cvs."auth users"' is not of type `INI atom (null, bool, int, float or string)'. Definition values:
       - In `/etc/nixos/configuration.nix':
           [
             "tridge"
             "susan"
           ]
```

### Expected behavior

Rsyncd builds without issue and runs with the specified auth users.


### Additional context

Tested on NixOS 24.05 with uname -a: `Linux beppo 6.9.3 #1-NixOS SMP PREEMPT_DYNAMIC Thu May 30 07:45:04 UTC 2024 x86_64 GNU/Linux`


### Notify maintainers

@ehmry , @stuebinm


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.05 (Uakari), 24.05.984.0b8e7a1ae5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317875
