From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make version check functions use full version
Date: Thu, 16 Jan 2025 03:04:48 +0000
Message-ID: <373380.rc1917599223@nixpkgs.nixlore.dev>
In-Reply-To: <373380.patch.61285018713b@nixpkgs.nixlore.dev>
References: <373380@nixpkgs.nixlore.dev> <373380.patch.61285018713b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373380#discussion_r1917599223
X-GitHub-Login: mweinelt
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

I wouldn't be opposed to just fixing the underlying issue.

```
pythonAtLeast = with sourceVersion; lib.versionAtLeast "${major}.${minor}.${patch}";
pythonAtLeast = with sourceVersion; lib.versionOlder "${major}.${minor}.${patch}";
