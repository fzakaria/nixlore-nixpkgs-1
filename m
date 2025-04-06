From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 22:55:30 +0000
Message-ID: <395906.rc2030295121@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030283632@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030283632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030295121
X-GitHub-Login: commiterate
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

https://gitlab.com/gitlab-org/gitlab-runner/-/blob/v17.2.0/helpers/certificate/x509_test.go?ref_type=tags#L65

https://github.com/golang/go/blob/go1.24.2/src/crypto/x509/platform_test.go#L170-L171

These are actually the right error messages to assert against, so Go's X.509 code isn't able to access the keychain or something in the Darwin sandbox.
