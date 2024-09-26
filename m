From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: init at 0.8.62
Date: Thu, 26 Sep 2024 14:03:08 +0000
Message-ID: <344492.rc1777144595@nixpkgs.nixlore.dev>
In-Reply-To: <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
References: <344492@nixpkgs.nixlore.dev> <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344492#discussion_r1777144595
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    inherit pname version src;
> +    modRoot = "./core";
> +    vendorHash = "sha256-2oDa0rwnT9lqHKnkOIsVqfh33jXeSrZ2exkow6UE05c=";
> +    buildPhase = ''
> +      runHook preBuild
> +      go build -ldflags="-w -s" -tags=with_gvisor -buildmode=c-shared -o $out/libclash.so
> +      runHook postBuild
> +    '';

```suggestion
    ldflags = [];//something
    GOFLAGS = [];//something
```

View https://ryantm.github.io/nixpkgs/languages-frameworks/go/
