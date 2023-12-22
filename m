From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 22 Dec 2023 16:22:57 +0000
Message-ID: <271071.rc1435198722@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1435198722
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -36,6 +36,8 @@
>  let
>    inherit (stdenv) is64bit;
>  
> +  name = args.name or "${args.pname}-${args.version}";

I think it'd be better to invert this; using name when pname and version do not exist. That should allow us to handle cases where name = null more gracefully.
