From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 14:23:02 +0000
Message-ID: <351315.rc1817860205@nixpkgs.nixlore.dev>
In-Reply-To: <351315.rc1817858351@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev> <351315.rc1817858351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#discussion_r1817860205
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

Ah, good point. Maybe I should just move the definition inside the `if`? If `@darwinMinVersion@` is set but there’s no `SDKROOT` defined then something is wrong and the logic can’t be trusted anyway, so erroring out in that case seems good to me.
