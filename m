From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyrtlsdr: change dependency rtl-sdr -> rtl-sdr-osmocom
Date: Wed, 17 Apr 2024 08:33:20 +0000
Message-ID: <304002.rc1568444961@nixpkgs.nixlore.dev>
In-Reply-To: <304002.patch.202a9cb8f827@nixpkgs.nixlore.dev>
References: <304002@nixpkgs.nixlore.dev> <304002.patch.202a9cb8f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304002#discussion_r1568444961
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
> @@ -3,7 +3,7 @@
>  , fetchFromGitHub
>  , cmake
>  , pkg-config
> -, rtl-sdr
> +, rtl-sdr-osmocom

What about:
```nix
  soapyrtlsdr = callPackage ../applications/radio/soapyrtlsdr {
    rtl-sdr = rtl-sdr-osmocom;
    inherit (darwin) libobjc;
    inherit (darwin.apple_sdk.frameworks) IOKit Security;
  };
```
