From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Tue, 12 Dec 2023 04:45:46 +0000
Message-ID: <273012.rc1423397365@nixpkgs.nixlore.dev>
In-Reply-To: <273012.patch.a9470a52f144@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev> <273012.patch.a9470a52f144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#discussion_r1423397365
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
> @@ -0,0 +1,27 @@
> [...]
> +      hash = "sha256-B18RNO+Rai5XE52TKdJV7eknosTZ+bRERkiU12d/kPU=";
> +    };
> +  in ''
> +    export SRCROOT=$PWD
> +    export DSTROOT=$out
> +    export PUBLIC_HEADERS_FOLDER_PATH=include
> +    export PRIVATE_HEADERS_FOLDER_PATH=include
> +    bash xcodescripts/headers.sh

```suggestion
    FEATURE_LEGACY_RUNE_APIS=1 FEATURE_LEGACY_UTMP_APIS=1 bash xcodescripts/headers.sh
```
