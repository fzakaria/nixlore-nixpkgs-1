From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 01:29:48 +0000
Message-ID: <273068.rc1423302747@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422890724@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422890724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423302747
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -192,6 +192,8 @@ let
>        ${lib.optionalString unshareCgroup "--unshare-cgroup"}
>        ${lib.optionalString dieWithParent "--die-with-parent"}
>        --ro-bind /nix /nix
> +      --ro-bind /etc /.host-etc
> +      --tmpfs /tmp

A counter-argument, for me, is that proper use of `buildFHSEnv` already pretty much requires properly set up xdg portals, so that opening things with `xdg-open` and the like doesn't run the programs inside the FHS env, causing various forms of havoc.

Even if the purpose isn't sandboxing, it necessarily comes with many of the same context management issues that sandboxing environments do. This hybrid sandbox-but-also-not environment we're using now has a lot of rough edges like that, and I feel like leaning in the direction of more sandboxing will be moving with the grain of what the relevant applications are supporting anyway (i.e. flatpak).
