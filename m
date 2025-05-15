From: "apgrucza" <apgrucza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.73.0 -> 2.75.1
Date: Thu, 15 May 2025 07:13:40 +0000
Message-ID: <407271.rc2090453285@nixpkgs.nixlore.dev>
In-Reply-To: <407271.patch.e51aae434d33@nixpkgs.nixlore.dev>
References: <407271@nixpkgs.nixlore.dev> <407271.patch.e51aae434d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407271#discussion_r2090453285
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
> @@ -8,25 +8,19 @@
> [...]
> -    substituteInPlace artifactory_test.go \
> -      --replace-fail \
> -      'deleteReceivedReleaseBundle(t, "cli-tests", "2")' \
> -      '// deleteReceivedReleaseBundle(t, "cli-tests", "2")'
> -  '';
> +  vendorHash = "sha256-1SLzXB9lw5U9xJtUqI5nSoeDEa2IT8FbRH11yEY8kS4=";
> +
> +  checkFlags = "-skip=^TestReleaseBundle";

The `postPatch` was no longer working as the code in `artifactory_test.go` had changed, so instead I am skipping the two `TestReleaseBundle*` tests, which will be more reliable.
