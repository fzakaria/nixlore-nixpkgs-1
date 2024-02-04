From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 22:13:18 +0000
Message-ID: <285089.rc1477465218@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477107119@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477107119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477465218
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +            anyhow::bail!("Could not get parent of path {}", path.as_ref().display())
> +        };
> +
> +        let contents = read_to_string(&path)
> +            .with_context(|| format!("Could not read file {}", path.as_ref().display()))?;
> +        let line_index = LineIndex::new(&contents);
> +
> +        Ok(rnix::Root::parse(&contents)

Oh that's a poor naming on `rnix`'s part then, because it doesn't throw away the error: https://docs.rs/rnix/latest/rnix/struct.Parse.html#method.ok :smile: 

I can add a comment here explaining this ;)
