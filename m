From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 00:33:43 +0000
Message-ID: <296321.rc1527381438@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527102110@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527102110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527381438
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
> @@ -1,114 +1,97 @@
> [...]
> -                         "-D_PW_YPTOKEN=\"__YP!\""
> -                         "-DAHZV1=64 "
> -                         "-DAU_SESSION_FLAG_HAS_TTY=0x4000"
> -                         "-DAU_SESSION_FLAG_HAS_AUTHENTICATED=0x4000"
> -                       ] ++ lib.optional (!stdenv.isLinux) " -D__FreeBSD__ ");
> +  env = {
> +    NIX_CFLAGS_COMPILE = "-iframework ${OpenDirectory}/Library/Frameworks/OpenDirectory.framework/Versions/A/Frameworks";
> +  };

I refactored the derivation to pass the paths needed for private headers and added them as dependencies in `meson.build`.
