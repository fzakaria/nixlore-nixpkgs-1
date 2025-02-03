From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make version check functions use full version
Date: Mon, 03 Feb 2025 12:36:29 +0000
Message-ID: <373380.rc1939307556@nixpkgs.nixlore.dev>
In-Reply-To: <373380.rc1917599223@nixpkgs.nixlore.dev>
References: <373380@nixpkgs.nixlore.dev> <373380.rc1917599223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373380#discussion_r1939307556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
> @@ -139,8 +139,16 @@ rec {
>      sitePackages
>      ;
>    inherit sourceVersion;
> -  pythonAtLeast = lib.versionAtLeast pythonVersion;
> -  pythonOlder = lib.versionOlder pythonVersion;

Actually this won't work for PyPy, which is at `sourceVersion` 7.3.17.
