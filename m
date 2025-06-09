From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: tidy logic for implied hardening flags
Date: Mon, 09 Jun 2025 16:19:14 +0000
Message-ID: <414842.rc2136026100@nixpkgs.nixlore.dev>
In-Reply-To: <414842.patch.f5efef283509@nixpkgs.nixlore.dev>
References: <414842@nixpkgs.nixlore.dev> <414842.patch.f5efef283509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414842#discussion_r2136026100
X-GitHub-Login: philiptaron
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

The file is inconsistent with respect to whether two newlines separate stanzas or whether a single newline does. I would gladly merge a PR that satisfied my [internal hobgoblin](https://www.goodreads.com/quotes/353571-a-foolish-consistency-is-the-hobgoblin-of-little-minds-adored) with regard to this style matter.
