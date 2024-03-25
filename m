From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/stdenv/generic/setup.sh: fix unbound variables and pass ShellCheck checks
Date: Mon, 25 Mar 2024 07:23:16 +0000
Message-ID: <298831.rc1537142552@nixpkgs.nixlore.dev>
In-Reply-To: <298831.patch.108a6d9a49bf@nixpkgs.nixlore.dev>
References: <298831@nixpkgs.nixlore.dev> <298831.patch.108a6d9a49bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298831#discussion_r1537142552
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1351,9 +1351,9 @@ checkPhase() {
>      if [[ -z "${checkTarget:-}" ]]; then
>          #TODO(@oxij): should flagsArray influence make -n?
>          if make -n ${makefile:+-f $makefile} check >/dev/null 2>&1; then
> -            checkTarget=check
> +            checkTarget="check"

This hunk (and the next) logically belong to the other commit (about the quoting).
