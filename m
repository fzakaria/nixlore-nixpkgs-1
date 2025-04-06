From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 22:37:32 +0000
Message-ID: <395906.rc2030291207@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030283632@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030283632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030291207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -57,24 +49,45 @@ buildGoModule rec {
> [...]
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=${version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.tag}"
> +    ];
>  
>    preCheck = ''
>      # Make the tests pass outside of GitLab CI
>      export CI=0
>    '';

> Oh it might be `__darwinAllowLocalNetworking` instead.
> 
> [NixOS/nix#11270](https://github.com/NixOS/nix/pull/11270)

Yes, sorry for the typo.
