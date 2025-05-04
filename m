From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: Fix RiscV cross-compile
Date: Sun, 04 May 2025 17:21:54 +0000
Message-ID: <404135.rc2072667040@nixpkgs.nixlore.dev>
In-Reply-To: <404135.patch.a210ac613b3a@nixpkgs.nixlore.dev>
References: <404135@nixpkgs.nixlore.dev> <404135.patch.a210ac613b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404135#discussion_r2072667040
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -7,6 +7,7 @@
>    pkg-config,
>    icu,
>    catch2_3,
> +  enableManpages ? !stdenv.buildPlatform.isRiscV64,

```suggestion
  enableManpages ? !stdenv.buildPlatform.isRiscV64 && !stdenv.buildPlatform.isLoongArch64,
```

A similar fix to this PR has been applied downstream on LoongArch64, see https://github.com/loongson-community/nixpkgs/commit/5bfec5c6a4dd4b1bed389e70f236afc90da296e3. It would be appreciated if loongarch64-linux could be added here.
