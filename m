From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 1.9.9.2 -> 2.0
Date: Sat, 28 Jun 2025 15:16:20 +0000
Message-ID: <415393.rc2173335075@nixpkgs.nixlore.dev>
In-Reply-To: <415393.patch.3587eb72e474@nixpkgs.nixlore.dev>
References: <415393@nixpkgs.nixlore.dev> <415393.patch.3587eb72e474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415393#discussion_r2173335075
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
> @@ -68,13 +103,19 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "USE_PULSEAUDIO" pulseSupport)

```suggestion
    (lib.cmakeBool "USE_NATIVE_AUDIO" (with stdenv.hostPlatform; isLinux || isDarwin))
```
