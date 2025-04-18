From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbits: enable on darwin
Date: Fri, 18 Apr 2025 13:27:37 +0000
Message-ID: <399324.rc2050629172@nixpkgs.nixlore.dev>
In-Reply-To: <399324.patch.e3b97888888b@nixpkgs.nixlore.dev>
References: <399324@nixpkgs.nixlore.dev> <399324.patch.e3b97888888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399324#discussion_r2050629172
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hobbits/package.nix b/pkgs/by-name/ho/hobbits/package.nix
> @@ -46,11 +48,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    meta = {
>      description = "Multi-platform GUI for bit-based analysis, processing, and visualization";
>      homepage = "https://github.com/Mahlet-Inc/hobbits";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ sikmir ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```

Actually, Unix includes systems such as BSD, Darwin, Linux, SunOS, Cygwin, and Redox.
