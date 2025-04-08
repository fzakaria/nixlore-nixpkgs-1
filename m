From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Tue, 08 Apr 2025 16:41:59 +0000
Message-ID: <397112.rc2033619444@nixpkgs.nixlore.dev>
In-Reply-To: <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2033619444
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/webrtc.nix b/pkgs/by-name/si/signal-desktop-source/webrtc.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "symbol_level=1"
> +    "rtc_include_tests=false"
> +    "rtc_enable_protobuf=false"
> +  ];
> +  ninjaFlags = [ "webrtc" ];
> +
> +  installPhase = ''
> +    install -D obj/libwebrtc.a $out/lib/libwebrtc.a

```suggestion
    install -D obj/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary}
```
