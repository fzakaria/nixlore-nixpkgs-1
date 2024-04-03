From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftc: pass -Xcc before -march
Date: Wed, 03 Apr 2024 04:43:13 +0000
Message-ID: <301103.rc1548903858@nixpkgs.nixlore.dev>
In-Reply-To: <301103.rc1548886656@nixpkgs.nixlore.dev>
References: <301103@nixpkgs.nixlore.dev> <301103.rc1548886656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301103#discussion_r1548903858
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -240,6 +240,11 @@ fi
>  # -target, which also happens to work with Swift.
>  if [[ -e $cc_wrapper/nix-support/add-local-cc-cflags-before.sh ]]; then
>      source $cc_wrapper/nix-support/add-local-cc-cflags-before.sh
> +    if [[ "${extraBefore[-1]}" =~ -march=.+ && "${extraBefore[-2]}" != "-Xcc" ]]; then
> +        last="${extraBefore[-1]}"
> +        extraBefore[-1]="-Xcc"
> +        extraBefore+=($last)
> +    fi

Ah, that's much nicer. Let me test this and if it works, I'll amend and force-push
