From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] manager-io: init 24.12.23.1999
Date: Wed, 25 Dec 2024 03:12:54 +0000
Message-ID: <368056.rc1897068543@nixpkgs.nixlore.dev>
In-Reply-To: <368056.patch.5507b054d7d9@nixpkgs.nixlore.dev>
References: <368056@nixpkgs.nixlore.dev> <368056.patch.5507b054d7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368056#discussion_r1897068543
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managerio/package.nix b/pkgs/by-name/ma/managerio/package.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
> +    hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
> +  };
> +  meta = {
> +    description = "Accounting software. Available for Windows, Mac and Linux.";
> +    homepage = "https://github.com/Manager-io/Manager";
> +    maintainers = with lib.maintainers; [ darwincereska ];

Need at least `meta.platforms`, `meta.license` (unknown - presumably freeware...?), `meta.sourceProvenance`
```suggestion
    maintainers = with lib.maintainers; [ darwincereska ];
    platforms = [
      "x86_64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
      # "x86_64-windows" # Windows ones are optional, really, feel free to exclude them
      # "i686-windows"
   ];
   license = with lib.licenses; [ free ]; # Unspecified freeware
   sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
