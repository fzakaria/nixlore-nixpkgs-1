From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textual: disable failing test
Date: Mon, 17 Feb 2025 01:08:28 +0000
Message-ID: <382679.rc1957469912@nixpkgs.nixlore.dev>
In-Reply-To: <382679.patch.db80889893b8@nixpkgs.nixlore.dev>
References: <382679@nixpkgs.nixlore.dev> <382679.patch.db80889893b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382679#discussion_r1957469912
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -92,6 +92,8 @@ buildPythonPackage rec {
>        # https://github.com/Textualize/textual/issues/5327
>        "test_cursor_page_up"
>        "test_cursor_page_down"
> +
> +      "test_async_reactive_watch_callbacks_go_on_the_watcher"

The error message shows that the test fails on Python3.12, but this set of ignored tests is only added for Python >= 3.13, so I don't think this is correct.

Furthermore I'm not sure that this is the correct list to add the ignored test to (assuming you mean to show that issue 5327 is the root-cause?)
The error messages in that issue don't match this one (RuntimeError: There is no current event loop in thread 'MainThread'.)
I think issue 5511 would be a better match; you'd have to add a new list for that, if you wish to indicate the cause of the failing test. I'm open to correction ofc :)
