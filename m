From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: deprecate pythonForBuild, replace with pythonOnBuildForHost
Date: Mon, 06 Nov 2023 02:33:36 +0000
Message-ID: <265764.rc1382728928@nixpkgs.nixlore.dev>
In-Reply-To: <265764.rc1382727673@nixpkgs.nixlore.dev>
References: <265764@nixpkgs.nixlore.dev> <265764.rc1382727673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265764#discussion_r1382728928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
> @@ -91,9 +91,9 @@ in rec {
>      pythonAtLeast = lib.versionAtLeast pythonVersion;
>      pythonOlder = lib.versionOlder pythonVersion;
>      inherit hasDistutilsCxxPatch;
> -    # TODO: deprecate
> -    # Not done immediately because its likely used outside Nixpkgs.
> -    pythonForBuild = pythonOnBuildForHost_overridden;
> +    pythonForBuild =

> Only used in ~66 places https://github.com/search?q=%2Fpython3.pythonForBuild%2F%20lang%3Anix%20NOT%20is%3Afork&type=code

There are a few more uses that aren't caught by that search string (like `inherit (python3) pythonForBuild`).  This PR should fix all of them.
