From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Wed, 16 Jul 2025 07:04:43 +0000
Message-ID: <425384.rc2209470645@nixpkgs.nixlore.dev>
In-Reply-To: <425384.rc2208085154@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev> <425384.rc2208085154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#discussion_r2209470645
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -671,6 +671,9 @@ let
>                substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$dev/nix-support/pg_config.env" \
>                  --replace-fail "${postgresql}" "$out" \
>                  --replace-fail "${postgresql.man}" "$out"
> +
> +              # populate nix-support/propagated-build-inputs
> +              eval fixupPhase

A proper derivation is probably the best solution in the near future.

`buildEnv` just wasn't build to handle [man outputs](https://github.com/NixOS/nixpkgs/blob/c8f05bbd5cfbfd6cfcb92c5b6312a11c69a2629c/pkgs/servers/sql/postgresql/generic.nix#L650), [dev outputs](https://github.com/NixOS/nixpkgs/blob/c8f05bbd5cfbfd6cfcb92c5b6312a11c69a2629c/pkgs/servers/sql/postgresql/generic.nix#L719) or now custom phases.

In the future, a generic wrapper would be nice, which combines all outputs from a list packages and produces a "normal" derivation with the same outputs. But how it decides to merge files like `nix-support/propagated-build-inputs` from multiple packages wouldn't be trivial and probably require manual logic.

For now this is the "cleanest" solution I could find. I thought that I have seen other packages use the same mechanism yesterday, but now I can't find them anymore (except two very weird uses).
