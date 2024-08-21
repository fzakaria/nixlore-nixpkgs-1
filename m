From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 01:31:01 +0000
Message-ID: <328849.rc1724167730@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.d2affad8b9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724167730
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrc/package.nix b/pkgs/by-name/mr/mrc/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "mrc";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-ib1UpkVZ28JwSUDwU5Hy9R28z7zP/YWogoPBkQ9qRRg=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "1.2.4 QUIET" ""

```suggestion
    sed -i 's/\(find_package([^ ]*\) [^ )]* QUIET)/\1)/g' CMakeLists.txt
```
