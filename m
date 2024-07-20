From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Sat, 20 Jul 2024 13:55:15 +0000
Message-ID: <328519.rc1685441199@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189987765@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189987765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685441199
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,88 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $TMPDIR/.gobuild-cache
> +    GOCACHE=$TMPDIR/.gobuild-cache go run . \
> +      --goos "${stdenv.targetPlatform.parsed.kernel.name}" \
> +      --goarch "${goarch stdenv.targetPlatform}"
> +
> +    mkdir -p $out/{bin,share/go}

Given that `mkdir` allows to create multiple directories simultaneously this could be shortened to, feel free to disregard if it hinders legibility.
```suggestion
    mkdir -p $TMPDIR/.gobuild-cache $out/{bin,share/go}
    GOCACHE=$TMPDIR/.gobuild-cache go run . \
      --goos "${stdenv.targetPlatform.parsed.kernel.name}" \
      --goarch "${goarch stdenv.targetPlatform}"

```
