From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Wed, 10 Apr 2024 14:46:52 +0000
Message-ID: <289642.rc1559584754@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1559584754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    owner = "lk108";
> +    repo = "deltatouch";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-tqcQmFmF8Z9smVMfaXOmXQ3Uw41bUcU4iUi8fxBlg8U=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [

```suggestion

  patches = [
    (fetchpatch {
      name = "0001-deltatouch-Fix-localisation.patch";
      url = "https://codeberg.org/lk108/deltatouch/commit/dcfdd8a0fca5fff10d0383f77f4c0cbea302de00.patch";
      hash = "sha256-RRjHG/xKtj757ZP2SY0GtWwh66kkTWoICV1vDkFAw3k=";
    })
  ];

  nativeBuildInputs = [
```
