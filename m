From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:48:00 +0000
Message-ID: <272380.rc1428616043@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428616043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +, preBuildNoSandbox ? ""
> +# the gradle commands for fetching the necessary dependencies
> +, gradleCommands ? "gradle nixDownloadDeps"
> +# run after fetching the dependencies (in sandbox)
> +, postBuild ? ""
> +# run after the sandbox for fetching dependencies has stopped
> +, postBuildNoSandbox ? ""
> +, mitmCachePort ? 1337

Maybe we should rely on something like ephemeral-port-reserve, to find a free and unused port
