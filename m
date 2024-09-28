From: "bornedj" <bornedj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 23:56:07 +0000
Message-ID: <343326.rc1779819964@nixpkgs.nixlore.dev>
In-Reply-To: <343326.rc1779812528@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.rc1779812528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779819964
X-GitHub-Login: bornedj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    tsc -b && yarn bazel build :npm
> +
> +    runHook postBuild
> +  '';

Oddly, using the yarnBuildHook and package.json script directly results in yarn attempting to install bazel on my machine. Explicitly doing the command instead of the equivalent script does not.
