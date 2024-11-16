From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Sat, 16 Nov 2024 21:00:26 +0000
Message-ID: <341253.rc1845238553@nixpkgs.nixlore.dev>
In-Reply-To: <341253.rc1836867983@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.rc1836867983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1845238553
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  appimageTools,
> +  targetPlatform,

So the basic idea is:
- buildPlatform = where the package is built (compiled)
- hostPlatform = where the package is run
- targetPlatform = platform for which the package can compile code

This is not a compiler, so it should not care about the targetPlatform at all. It is unfortunate that basically every other tool calls the host platform the "target".
