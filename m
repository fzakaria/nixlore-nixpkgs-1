From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:05:02 +0000
Message-ID: <521762.rc3369301622@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369301622
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607120502.7mMUhO6u4w-mfVTxEdPtv86iTiqA67dcTRyZqOUI4DA@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +    if !stdenv.hostPlatform.isLinux then
> +      ""
> +    else if stdenv.hostPlatform.isx86_64 then
> +      "x86_64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "arm64"
> +    else
> +      throw "thrive: unsupported Linux architecture (${stdenv.hostPlatform.system})";

Not necessarily linux and we don't print architecture
```suggestion
      throw "thrive: unsupported system (${stdenv.hostPlatform.system})";
```
