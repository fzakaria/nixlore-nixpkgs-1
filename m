From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Wed, 10 Jan 2024 16:31:03 +0000
Message-ID: <279892.rc1447630898@nixpkgs.nixlore.dev>
In-Reply-To: <279892.rc1447035493@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev> <279892.rc1447035493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#discussion_r1447630898
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nix-parse.yml b/.github/workflows/nix-parse.yml
> @@ -0,0 +1,35 @@
> [...]
> +        ref: refs/pull/${{ github.event.pull_request.number }}/merge
> +    - uses: cachix/install-nix-action@7ac1ec25491415c381d9b62f0657c7a028df52a7 # v24
> +    - name: Parse all changed or added nix files
> +      run: |
> +        ret=0
> +        while IFS= read -r file; do
> +          out="$(nix-instantiate --parse "$file")" || { echo "$out" && ret=1; }
> +        done < "$HOME/changed_files"

parallel could work (don't forget to cite) or alternatively https://github.com/shenwei356/rush. Also iirc the GH runners only have 2 cpus so not all that much of a big benefit to parallelize.
