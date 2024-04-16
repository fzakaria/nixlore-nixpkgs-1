From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb: add doc output
Date: Tue, 16 Apr 2024 10:45:10 +0000
Message-ID: <304403.rc1567141281@nixpkgs.nixlore.dev>
In-Reply-To: <304403.patch.1a9a8926617f@nixpkgs.nixlore.dev>
References: <304403@nixpkgs.nixlore.dev> <304403.patch.1a9a8926617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304403#discussion_r1567141281
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -24,9 +26,12 @@ stdenv.mkDerivation rec {
> [...]
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" ] ++ lib.optionals withDocs [ "doc" ];
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoreconfHook
> +  ] ++ lib.optional withDocs doxygen;

```suggestion
  ] ++ lib.optionals withDocs [ doxygen ];
```
