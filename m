From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: tidy logic for implied hardening flags
Date: Mon, 09 Jun 2025 18:19:51 +0000
Message-ID: <414842.rc2136233828@nixpkgs.nixlore.dev>
In-Reply-To: <414842.rc2136026100@nixpkgs.nixlore.dev>
References: <414842@nixpkgs.nixlore.dev> <414842.rc2136026100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414842#discussion_r2136233828
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -18,37 +18,33 @@ if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
> [...]
> +  fi
>    # strictflexarrays1 being unsupported implies strictflexarrays3 is unsupported
>    if [[ "$flag" = 'strictflexarrays1' ]] ; then
>      unset -v "hardeningEnableMap['strictflexarrays3']"
>    fi
>  done
>  
> +

This is deliberate in an attempt to "group" the make-things-explicit blocks, then the remove-unsupported-flags block, then the make-things-mutually-exclusive blocks
