From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Mon, 23 Sep 2024 12:24:54 +0000
Message-ID: <343184.rc1771305077@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1770742519@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1770742519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1771305077
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +rustPlatform.buildRustPackage {
> +
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "476a13ed2dfec064cc4bc8530ba432f30a9dfe9e";

Reverting this change, introduced vetting issue in CI:

```bash
       at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/ls/lsp-ai/package.nix:19:25:

           18|     repo = "lsp-ai";
           19|     rev = "refs/tags/v${version}";
             |                         ^
           20|     hash = "sha256-5chIz9uIKmwnZG1HjEjqZqoWi3aTmh51r5YJD21u2OE=";
- Nix evaluation failed for some package in `pkgs/by-name`, see error above
This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
```
