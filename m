From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Mon, 11 Dec 2023 17:49:36 +0000
Message-ID: <273068.rc1422890724@nixpkgs.nixlore.dev>
In-Reply-To: <273068.patch.ae98f5743e72@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.patch.ae98f5743e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1422890724
X-GitHub-Login: Atemu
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

This should be configurable (i.e. `privateTmp`). Probably even disabled by default, given that it's just steam with its asinine electron cookies clearing that really needs this.

Remember: Lots of things other than Steam use buildFHSEnv.
