From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textlint-rule-prh: init at 6.0.0
Date: Fri, 26 Jul 2024 09:01:15 +0000
Message-ID: <330122.rc1692740100@nixpkgs.nixlore.dev>
In-Reply-To: <330122.patch.81a8702fd902@nixpkgs.nixlore.dev>
References: <330122@nixpkgs.nixlore.dev> <330122.patch.81a8702fd902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330122#discussion_r1692740100
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textlint-rule-prh/package.nix b/pkgs/by-name/te/textlint-rule-prh/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "textlint-rule-prh";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-K2WkHh7sLnhObM2ThvdXVbZymLInjSB6XTshxALotKU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace package.json \
> +      --replace "git config --local core.hooksPath .githooks" ""

```suggestion
      --replace-fail "git config --local core.hooksPath .githooks" ""
```
