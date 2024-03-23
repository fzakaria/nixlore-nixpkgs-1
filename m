From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackit-cli: init at 0.1.0-prerelease.2
Date: Sat, 23 Mar 2024 16:49:05 +0000
Message-ID: <297245.rc1536660715@nixpkgs.nixlore.dev>
In-Reply-To: <297245.patch.971426ad4939@nixpkgs.nixlore.dev>
References: <297245@nixpkgs.nixlore.dev> <297245.patch.971426ad4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297245#discussion_r1536660715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = stackit-cli;
> +      command = "HOME=$TMPDIR stackit --version";
> +    };
> +    # Ensure that all 3 completion scripts exist AND have content (should be kept for regression testing)
> +    completion = runCommand "${pname}-test" {} ''
> +      [ $(find ${stackit-cli}/share -not -empty -type f | wc -l) -eq 3 ]

Just move this afte postInstall to fail the build immediately.
