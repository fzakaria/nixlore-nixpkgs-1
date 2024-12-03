From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add Nixpkgs lib-tests workflow
Date: Tue, 03 Dec 2024 14:20:07 +0000
Message-ID: <361447.rc1867810665@nixpkgs.nixlore.dev>
In-Reply-To: <361447.rc1867806368@nixpkgs.nixlore.dev>
References: <361447@nixpkgs.nixlore.dev> <361447.rc1867806368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361447#discussion_r1867810665
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-lib-tests.yml b/.github/workflows/eval-lib-tests.yml
> @@ -0,0 +1,27 @@
> [...]
> +          ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
> +        with:
> +          # explicitly enable sandbox
> +          extra_nix_config: sandbox = true
> +      - name: Building Nixpkgs lib-tests
> +        run: |
> +           nix-build --arg pkgs "import ./. {}" ./lib/tests/release.nix

I am not sure what would be the syntax for it, just use `fetchFromGitHub`? An example would be helpful.
