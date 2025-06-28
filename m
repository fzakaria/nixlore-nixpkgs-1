From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Sat, 28 Jun 2025 07:04:32 +0000
Message-ID: <407778.rc2173151967@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2173151967
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    for file in Base/res/emoji/*.png; do
> +
> +      i=$((i+1))
> +      echo "[$i/$(ls -1 Base/res/emoji/*.png | wc -l)] Converting $(basename -- $file)"
> +      python3 ${pixart2svg}/pixart2svg.py "$file" svgfiles/"$(basename -- ''${file%.*}).svg"
> +
> +    done

You can simplify and speed up building by utilizing [GNU Parallel](https://www.gnu.org/software/parallel/). It's not included by default so you need to add it to `nativeBuildInputs`. 
```suggestion
    total=$(ls -1 Base/res/emoji/*.png | wc -l)
    parallel -j$NIX_BUILD_CORES \
      echo {#}/$total Converting {/} \; python3 ${pixart2svg}/pixart2svg.py {} svgfiles/{/.}.svg \
      ::: Base/res/emoji/*.png;
```
