From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Tue, 13 May 2025 15:05:58 +0000
Message-ID: <405753.rc2087060362@nixpkgs.nixlore.dev>
In-Reply-To: <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2087060362
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    if stdenv.hostPlatform.isLinux then
> +      "sha256-+1zLd308zL+m68kLMeOWWxT0wYDgCd6g9cc2hEtaeUs="
> +    else if stdenv.hostPlatform.isDarwin then
> +      "sha256-2uB9+ABgv5O376LyHb0ShGjM4LHYzMRMxk/k+1LBmv0="
> +    else if stdenv.hostPlatform.isWindows then
> +      "sha256-46bQSPYctycizf2GXichd5V74LjxwIAPhBmklXAJ/Jg="
> +    else
> +      "";

```suggestion
      throw "Unsupported system: ${stdenv.hostPlatform.system}";
```
