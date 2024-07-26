From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 19:31:59 +0000
Message-ID: <330066.rc1693503587@nixpkgs.nixlore.dev>
In-Reply-To: <330066.rc1693501617@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.rc1693501617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693503587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> [...]
> +      - uses: cachix/install-nix-action@ba0dd844c9180cbf77aa72a116d6fbc515d0e87b # v27
> +        with:
> +          # explicitly enable sandbox
> +          extra_nix_config: sandbox = true
> +          nix_path: nixpkgs=${{ env.url }}
> +      - name: Install nixf and jq
> +        # provided jq is incompatible with our expression
> +        run: "nix-env -f '<nixpkgs>' -iAP nixf jq"

runner@fv-az573-860:~/work/dotfiles/dotfiles$ jq --version
jq-1.6
