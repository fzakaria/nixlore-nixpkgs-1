From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkcs11-dnie: init at 1.6.8-1
Date: Tue, 18 Nov 2025 22:02:45 +0000
Message-ID: <405382.rc2539760251@nixpkgs.nixlore.dev>
In-Reply-To: <405382.patch.67607e1264f3@nixpkgs.nixlore.dev>
References: <405382@nixpkgs.nixlore.dev> <405382.patch.67607e1264f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405382#discussion_r2539760251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkcs11-dnie/package.nix b/pkgs/by-name/li/libpkcs11-dnie/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +let
> +  libassuan_2_5_7 = libassuan.overrideAttrs (oldAttrs: {
> +    src = fetchurl {
> +      url = "https://www.gnupg.org/ftp/gcrypt/libassuan/libassuan-2.5.7.tar.bz2";
> +      sha256 = "sha256-AQMIH/wng4ouUEeRU8oQXoc9PWXYqVkygunJTH5q+3Y=";
> +    };
> +  });

```suggestion
  libassuan_2 = libassuan.overrideAttrs (oldAttrs: {
    version = "2.5.7";

    src = fetchurl {
      url = "https://www.gnupg.org/ftp/gcrypt/libassuan/libassuan-2.5.7.tar.bz2";
      hash = "sha256-AQMIH/wng4ouUEeRU8oQXoc9PWXYqVkygunJTH5q+3Y=";
    };
  });
```
