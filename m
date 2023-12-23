From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Sat, 23 Dec 2023 21:19:07 +0000
Message-ID: <276106.rc1435709337@nixpkgs.nixlore.dev>
In-Reply-To: <276106.rc1435654116@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.rc1435654116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435709337
X-GitHub-Login: 9ary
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

Just for the record:
- all the RFC42 changes for 23.05 were listed under the notable changes section https://nixos.org/manual/nixos/stable/release-notes#sec-release-23.05-notable-changes
- for 23.11, the two mentions of it are under breaking changes
  - `services.knot` added `.settings`, which supersedes `.extraConfig`. The latter was deprecated, but not removed, and will throw a warning if used.
  - `services.sslh` added the appropriate rename modules

Since this isn't a hard breaking change but a deprecation, I'd be inclined to agree that "notable changes" is a better fit.
