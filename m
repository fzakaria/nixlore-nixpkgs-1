From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: fix `nix flake check --all-systems --no-build` again
Date: Wed, 02 Apr 2025 18:33:57 +0000
Message-ID: <395520.rc2025384554@nixpkgs.nixlore.dev>
In-Reply-To: <395520.rc2025378257@nixpkgs.nixlore.dev>
References: <395520@nixpkgs.nixlore.dev> <395520.rc2025378257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395520#discussion_r2025384554
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -47,6 +47,9 @@ jobs:
>          with:
>            extra_nix_config: sandbox = true
>  
> +      - name: Ensure flake outputs on all systems still evaluate
> +        run: nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build

I don't mind, but I intentionally put this on the critical path so that the flake keeps working, instead of breaking every few months :laughing:
