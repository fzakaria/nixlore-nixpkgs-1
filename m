From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umurmur: add patch that fixes the crash
Date: Thu, 06 Mar 2025 15:08:42 +0000
Message-ID: <387384.rc1983532526@nixpkgs.nixlore.dev>
In-Reply-To: <387384.patch.45356cfc345c@nixpkgs.nixlore.dev>
References: <387384@nixpkgs.nixlore.dev> <387384.patch.45356cfc345c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387384#discussion_r1983532526
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umurmur/package.nix b/pkgs/by-name/um/umurmur/package.nix
> @@ -26,10 +27,12 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  # https://github.com/umurmur/umurmur/issues/176
> -  postPatch = ''
> -    sed -i '/CRYPTO_mem_ctrl(CRYPTO_MEM_CHECK_ON);/d' src/ssli_openssl.c
> -  '';
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/umurmur/umurmur/issues/175
    (fetchpatch {
```
