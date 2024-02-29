From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 20:59:40 +0000
Message-ID: <290743.rc1508187889@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503044233@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503044233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508187889
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -276,51 +292,86 @@ fn by_name(
> [...]
> +                        // Parse the Nix file in the location
> +                        let nix_file = nix_file_store.get(&location.file)?;
> +
> +                        // The relative path of the Nix file, for error messages
> +                        let relative_file =
> +                            location.relative_file(nixpkgs_path).with_context(|| {
> +                                format!(
> +                                    "Failed to resolve location file of attribute {attribute_name}"

I like "defined", will change :)
