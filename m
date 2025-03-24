From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-full
Date: Mon, 24 Mar 2025 17:56:21 +0000
Message-ID: <392771.c2748977070@nixpkgs.nixlore.dev>
In-Reply-To: <392771@nixpkgs.nixlore.dev>
References: <392771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392771#issuecomment-2748977070
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the `version` field is empty in the `lcevc_dec.pc` file:

```
prefix=${pcfiledir}/../..
libdir=/nix/store/rziv2fqxqhh4nb9q3aykxhr2fmvwk64g-lcevcdec-3.3.5-lib/lib
includedir=/nix/store/gkic4l5hajqd9zg4w4rj3b4pfiwc1h02-lcevcdec-3.3.5-dev/include

Name: lcevc_dec
Description: LCEVC Decoder SDK
Version: 
Libs: -L"${libdir}" -llcevc_dec_api
Libs.private: -lpthread -llcevc_dec_core
Cflags: -I"${includedir}"
```
