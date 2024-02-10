From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Sat, 10 Feb 2024 03:51:04 +0000
Message-ID: <286284.rc1484944284@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479748022@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479748022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1484944284
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +        };
> +    };
> +
> +  buildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    unzip $src
> +  '';

Applying this suggestion causes the derivation to fail with : 
```
unpacker appears to have produced no directories
error: builder for '/nix/store/dnl8nanyrn6h9pza39a0j00bpi274qzv-xcbeautify-1.4.0.drv' 
failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/cxff104068z4yp9ggckns70nyry6s4rf-xcbeautify-1.4.0-arm64-apple-macosx.zip
       > unpacker appears to have produced no directories
       For full logs, run 'nix log /nix/store/dnl8nanyrn6h9pza39a0j00bpi274qzv-xcbeautify-1.4.0.drv'.
error: build of '/nix/store/3i43r4jb6f3aqacnmfi0mlrznxlab7wj-fastlane-2.217.0.drv', 
'/nix/store/cvjgf9qc1p329f5vdvfwn0w44cj45igm-status-go-0.174.3-c15f9e7-ios.drv', 
'/nix/store/dnl8nanyrn6h9pza39a0j00bpi274qzv-xcbeautify-1.4.0.drv' failed
make: *** [shell] Error 1
```
