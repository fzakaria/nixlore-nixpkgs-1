From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deadlinks: fix build
Date: Tue, 05 Nov 2024 12:44:51 +0000
Message-ID: <353755.rc1829291207@nixpkgs.nixlore.dev>
In-Reply-To: <353755.patch.5955b4feac7f@nixpkgs.nixlore.dev>
References: <353755@nixpkgs.nixlore.dev> <353755.patch.5955b4feac7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353755#discussion_r1829291207
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-deadlinks/default.nix b/pkgs/development/tools/rust/cargo-deadlinks/default.nix
> @@ -16,6 +16,9 @@ rustPlatform.buildRustPackage rec {
>    checkFlags = [
>      # uses internet
>      "--skip non_existent_http_link --skip working_http_check"
> +    # makes assumption about HTML paths that changed in rust 1.82.0
> +    "--skip simple_project::it_checks_okay_project_correctly"
> +    "--skip cli_args::it_passes_arguments_through_to_cargo"

(Better to, but not required here)

```suggestion
    "--skip=cli_args::it_passes_arguments_through_to_cargo"
```
