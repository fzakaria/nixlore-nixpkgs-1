From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-gra: init at 0.6.0; karlender: 0.9.2 -> 0.10.4, refactor
Date: Wed, 06 Nov 2024 07:21:06 +0000
Message-ID: <353793.rc1830502176@nixpkgs.nixlore.dev>
In-Reply-To: <353793.patch.9a47d382c37a@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev> <353793.patch.9a47d382c37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793#discussion_r1830502176
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    (fetchpatch {
> +      url = "https://gitlab.com/floers/calendar-stuff/karlender/-/commit/ce50c68323a834a0ee2cbff88ed285a971dfd91e.patch";
> +      hash = "sha256-0hGgJPwnSNGTO/eiooQkQlBJ4brbaWVKRY6MT1PZApg=";
> +    })
> +    (fetchpatch {
> +      url = "https://gitlab.com/floers/calendar-stuff/karlender/-/commit/98282a07aa92adeadeb5cff4fae2f32b73468357.patch";
> +      hash = "sha256-nfbFdRYGmBzhaNwqwc8qXE9zCScT4Ra9bAth3i0q+qM=";
> +    })

I only added this commit because the CI on GitLab kept failing. Just now I realized these are compile warnings/hints treated as errors. I think for simplicity we don't need to fetch that patch as it still builds in nixpkgs (and one of those lints wasn't fixed before, if you want to keep it please update).
