From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Sat, 23 Dec 2023 17:04:16 +0000
Message-ID: <276106.rc1435654116@nixpkgs.nixlore.dev>
In-Reply-To: <276106.r1795456208@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.r1795456208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435654116
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -52,6 +52,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.11, `pkgs.nextcloud27` will be installed by default.
>    - Please note that an upgrade from v26 (or older) to v28 directly is not possible. Please upgrade to `nextcloud27` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring [`services.nextcloud.package = pkgs.nextcloud27;`](options.html#opt-services.nextcloud.package).
>  
> +- `security.pam.u2f` now follows RFC42.
> +  All module options are now settable through the freeform `.settings`.
> +

I don't think this is a backward incompatibility since you added the renamed option modules. It will be a backward incompatibility when those rename modules are eventually removed.

When I add this patch to a config using `u2f`, the build succeeds and just logs these warnings:

```
trace: warning: The option `security.pam.u2f.cue' defined in `/etc/nixos/security/u2f.nix' has been renamed to `security.pam.u2f.settings.cue'.
trace: warning: The option `security.pam.u2f.authFile' defined in `/etc/nixos/security/u2f.nix' has been renamed to `security.pam.u2f.settings.authfile'.
```
