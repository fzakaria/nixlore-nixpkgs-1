From: "qdlmcfresh" <qdlmcfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 01 Nov 2023 20:25:22 +0000
Message-ID: <264410.rc1379297254@nixpkgs.nixlore.dev>
In-Reply-To: <264410.rc1379284371@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.rc1379284371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1379297254
X-GitHub-Login: qdlmcfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  passthru.driverPath = "/lib/libfprint-2/tod-1";
> +
> +  meta = with lib; {
> +    description = "Elan(04f3:0c4b) driver module for libfprint-2-tod Touch OEM Driver";
> +    homepage = "https://support.lenovo.com/us/en/downloads/ds560939-elan-fingerprint-driver-for-ubuntu-2204-thinkpad-e14-gen-4-e15-gen-4";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

True, i wanted to ask about this but forgot about it again ...
I think this should be fixed in the other libfprint-tod-drivers aswell.
For example here https://github.com/NixOS/nixpkgs/blob/747e3067461e130d9540c6a284b4e5c33fc0dde7/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix#L42
