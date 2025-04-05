From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmp3splt: fix buffer overflow
Date: Sat, 05 Apr 2025 15:00:57 +0000
Message-ID: <396257.rc2029892591@nixpkgs.nixlore.dev>
In-Reply-To: <396257.patch.a82dde4f9f46@nixpkgs.nixlore.dev>
References: <396257@nixpkgs.nixlore.dev> <396257.patch.a82dde4f9f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396257#discussion_r2029892591
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmp3splt/package.nix b/pkgs/by-name/li/libmp3splt/package.nix
> @@ -16,6 +17,15 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # Fix buffer overflow in string formatting: https://github.com/mp3splt/mp3splt/pull/368
> +    (fetchpatch {
> +      url = "https://github.com/mp3splt/mp3splt/commit/2c0bb6891349ed880634352e4551ed48002e53eb.patch";
> +      hash = "sha256-F/OU6FW8FlXoyCGzg5qhMjrXaizxgt2T2MAxoTlz82g=";
> +      stripLen = 1;
> +    })
> +  ];

Please include the patch as file. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
