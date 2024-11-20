From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Wed, 20 Nov 2024 08:03:35 +0000
Message-ID: <356763.rc1849796770@nixpkgs.nixlore.dev>
In-Reply-To: <356763.patch.d77191f776ca@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev> <356763.patch.d77191f776ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#discussion_r1849796770
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
> @@ -14,6 +14,12 @@ stdenv.mkDerivation {
>  
>    postUnpack = "sourceRoot=\${sourceRoot}/libiberty";
>  
> +  # needed until config scripts are updated to not use /usr/bin/uname on FreeBSD native
> +  # updateAutotoolsGnuConfigScriptsHook doesn't seem to work here

updateAutotoolsGnuConfigScriptsHook only looks in `.`, so instead of using `sourceRoot` to change directory after `unpackPhase` we would need to `cd` in `preConfigure` to make it work…

Alternatively we could make the directory configurable in the setup hook 🤔
