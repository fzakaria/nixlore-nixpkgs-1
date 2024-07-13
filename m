From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 21:58:45 +0000
Message-ID: <326785.rc1676957239@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676955595@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676955595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676957239
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,30 @@
> -{ linkFarmFromDrvs, fetchurl }:
> +{ linkFarmFromDrvs, substituteAll, fetchurl, stdenvNoCC, zip }:

Huh, I wonder why my editor didn't tell me that!
