From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Tue, 24 Oct 2023 17:43:16 +0000
Message-ID: <261939.rc1370594948@nixpkgs.nixlore.dev>
In-Reply-To: <261939.rc1369930492@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev> <261939.rc1369930492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939#discussion_r1370594948
X-GitHub-Login: infinisil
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

It looks like the `duplicates_by` iterator only contains one duplicate and not two, which we need for the error here, so this doesn't quite work unfortunately.
