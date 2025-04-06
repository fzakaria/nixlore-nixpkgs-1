From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 22:56:44 +0000
Message-ID: <395906.rc2030295429@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030283632@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030283632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030295429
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

> so Go's X.509 code isn't able to access the keychain or something in the Darwin sandbox.

This is not surprising to me. Let's just skip those tests on darwin.
