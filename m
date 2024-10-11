From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.locale: restore locale data
Date: Fri, 11 Oct 2024 20:37:45 +0000
Message-ID: <347817.rc1797403259@nixpkgs.nixlore.dev>
In-Reply-To: <347817.rc1796565299@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev> <347817.rc1796565299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817#discussion_r1797403259
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -76,25 +112,53 @@ mkAppleDerivation {
> [...]
>  
> -  postBuild = ''
> -    # Build the locales TODO
> -  '';
> +  buildPhase =
> +    ''
> +      ninjaBuildPhase
> +    ''

`ninjaBuildPhase` and `bmakeBuildPhase` run the hooks. Putting `bmakeBuildPhase` in `postBuild` causes it to go into an infinite loop. I want the flag handling of both hooks without their invoking `preBuild` and `postBuild` hooks, but there’s no way to do that currently.
