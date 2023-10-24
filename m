From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 10:16:46 +0000
Message-ID: <261939.rc1369930492@nixpkgs.nixlore.dev>
In-Reply-To: <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.patch.82e708c19230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1369930492
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/structure.rs b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
> @@ -1,152 +1,172 @@
> [...]
> +                    .map(|(l, r)| {
> +                        NixpkgsProblem::CaseSensitiveDuplicate {
> +                            relative_shard_path: relative_shard_path.clone(),
> +                            first: l.file_name(),
> +                            second: r.file_name(),
> +                        }
> +                        .into_result::<()>()
> +                    });

Since itertools are already pulled in, could you use [duplicates_by](https://docs.rs/itertools/latest/itertools/trait.Itertools.html#method.duplicates_by) here to make it a bit cleaner?

Maybe the `Hash` bound is a problem though.
