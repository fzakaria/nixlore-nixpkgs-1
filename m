From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add github action to evaluate nixos options
Date: Tue, 03 Dec 2024 12:56:29 +0000
Message-ID: <360876.rc1867678193@nixpkgs.nixlore.dev>
In-Reply-To: <360876.rc1865871860@nixpkgs.nixlore.dev>
References: <360876@nixpkgs.nixlore.dev> <360876.rc1865871860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360876#discussion_r1867678193
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixos-options.yml b/.github/workflows/nixos-options.yml
> @@ -0,0 +1,30 @@
> [...]
> +          extra_nix_config: sandbox = true
> +      - name: Building NixOS options
> +        run: |
> +           nix-build ./nixos/release.nix \
> +             -I ./. \
> +             --option restrict-eval true \
> +             --option allow-import-from-derivation false \
> +             -A options

Ok, but can we also build the aarch64-linux ones?
