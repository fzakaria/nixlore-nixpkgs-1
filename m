From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Mon, 26 Aug 2024 16:47:17 +0000
Message-ID: <329764.rc1731517051@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1730997115@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1730997115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1731517051
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    coreutils
> +    makeWrapper
> +    unzip
> +  ];
> +
> +  doCheck = false;
> +
> +  installPhase = ''

Hmm probably the Maven command extracting the project's version for finding the output `.zip` file. It's silent since I added `--quiet` so any other logs that are printed alongside the project version number are omitted when stored in the `MAVEN_PROJECT_VERSION` environment variable.

I'll try building + testing on an x86-64 Linux machine as well.

Package consumer dev shell test repository: https://github.com/commiterate/test-sonar-scanner-cli
