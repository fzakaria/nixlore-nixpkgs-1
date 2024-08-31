From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nix-format: Improve error message
Date: Sat, 31 Aug 2024 16:48:39 +0000
Message-ID: <337577.rc1739819754@nixpkgs.nixlore.dev>
In-Reply-To: <337577.patch.249d4a97d51c@nixpkgs.nixlore.dev>
References: <337577@nixpkgs.nixlore.dev> <337577.patch.249d4a97d51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337577#discussion_r1739819754
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -83,7 +83,7 @@ jobs:
>  
>            if (( "${#unformattedFiles[@]}" > 0 )); then
>              echo "Some new/changed Nix files are not properly formatted"
> -            echo "Please go to the Nixpkgs root directory, run \`nix-shell\`, then:"
> +            echo "Please format them using the Nixpkgs-specific \`nixfmt\` by going to the Nixpkgs root directory, running \`nix-shell\`, then:"

If this were single-quoted, I think the backticks wouldn't need escaping anymore?
```suggestion
            echo 'Please format them using the Nixpkgs-specific `nixfmt` by going to the Nixpkgs root directory, running `nix-shell`, then:'
```

Not important though, if you'd rather consistently use double-quotes.
