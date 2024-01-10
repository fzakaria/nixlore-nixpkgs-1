From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Wed, 10 Jan 2024 09:16:56 +0000
Message-ID: <279892.rc1447089583@nixpkgs.nixlore.dev>
In-Reply-To: <279892.rc1447035493@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev> <279892.rc1447035493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#discussion_r1447089583
X-GitHub-Login: dasJ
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

I agree but I am not able to handle the output correctly. `nix-instantiate` will print the parsed expression when it parses correctly, cluttering the output massively. I haven't found anything better than this loop.
