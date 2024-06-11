From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Tue, 11 Jun 2024 22:42:56 +0000
Message-ID: <317258.rc1635556964@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.f6b705d0bfb4@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.f6b705d0bfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1635556964
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/aseprite/default.nix b/pkgs/applications/editors/aseprite/default.nix
> @@ -12,42 +12,62 @@
> [...]
> +      owner = "aseprite";
> +      repo = "strings";
> +      rev = "e18a09fefbb6cd904e506183d5fbe08558a52ed4";
> +      hash = "sha256-GyCCxbhgf0vST20EH/+KkNLrF+U9Xzgpxlao8s925PQ=";
> +    };
> +  in ''
>      sed -i src/ver/CMakeLists.txt -e "s-set(VERSION \".*\")-set(VERSION \"$version\")-"
> +    rm -rf data/strings && cp -r ${strings} $_

```suggestion
    rm -rf data/strings
    cp -r ${strings} data/strings
```
