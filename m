From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Thu, 16 May 2024 00:04:26 +0000
Message-ID: <311928.rc1602386057@nixpkgs.nixlore.dev>
In-Reply-To: <311928.rc1601942691@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.rc1601942691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1602386057
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -4,6 +4,7 @@
>  , fetchpatch
>  , ncurses
>  , pcre2
> +, withSecure ? false

Since `--with-security` disables the pipe operator, I think this will break our default `programs.less.lessopen` to use `lesspipe(1)`. It would also just a breaking change in terms of less(1) functionality that users might rely on.

But it would be nice for something so core to be simpler/safer out-the-box. It's less surprising and more easily discoverable to have to opt-into full-featured ("hey I'm missing this feature!") than to opt-into safer-out-the-box ("oops, I didn't realise less magically piped this untrusted binary into a suite of tools"). I realise the boundary is blurry though.

I'll rework this PR to:
* set `withSecure` to true by default
* introduce `pkgs.lessFull`, which sets `withSecure = false`
* remove `pkgs.lessSecure`
* set `programs.less.lessopen` to null by default, or lesspipe.sh  if `programs.less.package` is set to `pkgs.lessFull`.

How does that sound?
