From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 22:50:50 +0000
Message-ID: <285089.rc1477470990@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477106998@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477106998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477470990
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +            Entry::Occupied(entry) => Ok(entry.into_mut()),
> +            Entry::Vacant(entry) => Ok(entry.insert(NixFile::new(path)?)),
> +        }
> +    }
> +}
> +
> +/// A type to represent the result when trying to initialise a `NixFile`.
> +type NixFileResult = Result<NixFile, rnix::parser::ParseError>;

Originally I was thinking that consumers might want to be able to distinguish the parse error and handle it in different ways, but that's really not necessary after all. I'll fold this into `anyhow::Result` :)
