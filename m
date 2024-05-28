From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: migrate to by-name
Date: Tue, 28 May 2024 13:31:20 +0000
Message-ID: <314612.rc1617253882@nixpkgs.nixlore.dev>
In-Reply-To: <314612.rc1617050638@nixpkgs.nixlore.dev>
References: <314612@nixpkgs.nixlore.dev> <314612.rc1617050638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314612#discussion_r1617253882
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbqn/package.nix b/pkgs/by-name/db/dbqn/package.nix
> @@ -3,7 +3,7 @@
>  , fetchFromGitHub
>  , jdk
>  , makeWrapper
> -, buildNativeImage ? true
> +, buildNativeImage ? false

I do not believe so.
The top-level provides both dbqn and dbqn-native.
To the end user it makes no difference.

The default as false is mostly to not bring JDK under scope by accident.

(On the other hand I can write this at the commit message.)
