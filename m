From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 03 Jul 2024 11:59:42 +0000
Message-ID: <272380.rc1664075387@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1663852473@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1663852473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1664075387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,152 @@
> [...]
> +# this is relevant for downstream users
> +, bwrapFlags ? "--ro-bind \"$PWD\" \"$PWD\""
> +# run before fetching the dependencies (in sandbox)
> +, preBuild ? ""
> +# the gradle commands for fetching the necessary dependencies
> +, script ? "gradle nixDownloadDeps"
> +# run after fetching the dependencies (in sandbox)
> +, postBuild ? ""

Maybe call it gradleUpdateCommands or Script or something to better indicate that it isn't run by the normal phases?
