From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, steam: various fixes
Date: Tue, 12 Dec 2023 02:44:22 +0000
Message-ID: <273068.rc1423340495@nixpkgs.nixlore.dev>
In-Reply-To: <273068.rc1422890724@nixpkgs.nixlore.dev>
References: <273068@nixpkgs.nixlore.dev> <273068.rc1422890724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273068#discussion_r1423340495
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

Ok, yeah. After some thought, I agree.

The goal of `buildFHSEnv` is compatibility, and isolating `/tmp` is not a sensible default from the perspective of that goal.
