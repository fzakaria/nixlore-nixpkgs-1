From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Mon, 17 Jun 2024 19:38:53 +0000
Message-ID: <294314.rc1643348554@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1643348554
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    for f in $(find src/ -type f); do
> +      grep -q "/bin/cat" "$f" && \
> +      substituteInPlace "$f" \
> +        --replace-fail '/bin/cat' '${coreutils}/bin/cat' || true
> +    done

What's the point of using `--replace-fail` if eventually you use `|| true`? I noticed that you just moved the expression, and wanted to tide it up etc, so I'm sorry that someone else's bad quality Bash writing responsibility falls upon you, but I must express an alternative approach to this:

```suggestion
    find src/ -type f -exec grep -q "/bin/cat" {} \; | while read f; do
      substituteInPlace "$f" \
        --replace-fail '/bin/cat' '${coreutils}/bin/cat'
    done
```
