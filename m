From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: Fix build for macos arm64
Date: Sat, 19 Apr 2025 08:53:09 +0000
Message-ID: <400000.rc2051434233@nixpkgs.nixlore.dev>
In-Reply-To: <400000.patch.d6718a88debe@nixpkgs.nixlore.dev>
References: <400000@nixpkgs.nixlore.dev> <400000.patch.d6718a88debe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400000#discussion_r2051434233
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -22,6 +22,8 @@ let
>    pname = "ghidra";
>    version = "11.2.1";
>  
> +  isMacArm64 = stdenv.isDarwin && stdenv.isAarch64;

```suggestion
  isMacArm64 = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
```
