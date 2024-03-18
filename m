From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Mon, 18 Mar 2024 21:34:10 +0000
Message-ID: <275701.rc1529312492@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.187058a6f073@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.187058a6f073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1529312492
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
> @@ -19,6 +19,7 @@ assertExecutable() {
>  #                          (if unset or empty, defaults to EXECUTABLE)
>  # --inherit-argv0        : the executable inherits argv0 from the wrapper.
>  #                          (use instead of --argv0 '$0')
> +# --resolve-argv0    : if argv0 doesn't include a / character, resolve it against PATH

Do we also need to add this flag to the shell wrapper? Not used by Python, I think, but it seems these are supposed to maintain the same interface.
