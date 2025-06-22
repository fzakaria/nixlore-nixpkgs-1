From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add native dialog
Date: Sun, 22 Jun 2025 07:06:06 +0000
Message-ID: <416597.rc2160244061@nixpkgs.nixlore.dev>
In-Reply-To: <416597.rc2160115794@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev> <416597.rc2160115794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597#discussion_r2160244061
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/fix_native_dialog.patch b/pkgs/by-name/ca/calibre/fix_native_dialog.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 8b78c6f8cc..19118dd0ce 100644
> +--- a/src/calibre/gui2/__init__.py
> ++++ b/src/calibre/gui2/__init__.py
> +@@ -969,7 +969,7 @@ def file_icon_provider():
> +     from calibre.gui2.win_file_dialogs import is_ok as has_windows_file_dialog_helper
> +     has_windows_file_dialog_helper = has_windows_file_dialog_helper()
> + has_linux_file_dialog_helper = False
> +-if not iswindows and not ismacos and 'CALIBRE_NO_NATIVE_FILEDIALOGS' not in os.environ and getattr(sys, 'frozen', False):

No.

> It is only enabled for frozen installs, because it circumvents builtin Qt policy.

That is the definition of getattr.

It is a FATAL programming logic error to attempt to access `sys.frozen`, which doesn't exist to be used. It raises AttributeError and aborts with an exception.

getattr is an exception-catching technology. It says "if this would raise an exception, catch the exception and just return a fallback value, in this case the fallback value is false".

That is why "False" is literally there in the "fallback value" argument position.

Is there a reason you are asking questions about "Python 101: writing your first hello world program"? Can't we just assume calibre, which is half a million lines of python code, is written by someone who knows how to write semantically correct python? If the goal was to have that evaluate as true for frozen installs and false for non-frozen installs, there is almost surely not a logic error that makes it evaluate as true for both cases.
