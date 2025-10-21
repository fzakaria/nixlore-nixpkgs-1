From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamcmd: support x86_64-darwin
Date: Tue, 21 Oct 2025 14:37:30 +0000
Message-ID: <394695.rc2448601393@nixpkgs.nixlore.dev>
In-Reply-To: <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
References: <394695@nixpkgs.nixlore.dev> <394695.patch.58d95fea9981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394695#discussion_r2448601393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamcmd/package.nix b/pkgs/by-name/st/steamcmd/package.nix
> @@ -3,19 +3,32 @@
> [...]
>    pname = "steamcmd";
>    version = "20180104"; # According to steamcmd_linux.tar.gz mtime
>  
> -  src = fetchurl {
> -    url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
> -    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
> -  };
> +  src = srcs.${stdenv.hostPlatform.system};

This needs an or throw as otherwise it produces a syntax error on other platforms.
