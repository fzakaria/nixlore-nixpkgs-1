From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 14:29:40 +0000
Message-ID: <351315.rc1817861326@nixpkgs.nixlore.dev>
In-Reply-To: <351315.rc1817858351@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev> <351315.rc1817858351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#discussion_r1817861326
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -118,6 +118,19 @@ badPath() {
> [...]
>  }
>  
> +# Like `badPath`, but handles paths that may be interpreted relative to
> +# `$SDKROOT` on Darwin. For example, `-L/usr/lib/swift` is interpreted
> +# as `-L$SDKROOT/usr/lib/swift` when `$SDKROOT` is set and
> +# `$SDKROOT/usr/lib/swift` exists.
> +badPathWithDarwinSdk() {
> +    sdkPath=$SDKROOT/$1

I’ve changed this logic to hopefully be `set -u`‐proof without silently hiding `$SDKROOT` errors in the future; let me know what you think.
