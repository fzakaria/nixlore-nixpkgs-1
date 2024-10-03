From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:17:01 +0000
Message-ID: <346043.rc1786899130@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786225855@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786225855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786899130
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh b/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh
> @@ -0,0 +1,16 @@
> [...]
> +local sdkVersionVar=NIX_APPLE_SDK_VERSION${role_post}
> +local developerDirVar=DEVELOPER_DIR${role_post}
> +
> +local sdkVersion=(@sdkVersion@)
> +sdkVersion=$(printf "%02d%02d%02d" ${sdkVersion[0]-0} ${sdkVersion[1]-0} ${sdkVersion[2]-0})
> +
> +if [ "$sdkVersion" -gt "${!sdkVersionVar-000000}" ]; then
> +    export "$developerDirVar"='@out@'

It’s substituted by `substitute` in the derivation. That’s why I can’t use `replaceVars`. If I try using `placeholder "out"` with `replaceVars`, it resolves to the derivation created by `replaceVars`.
