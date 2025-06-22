From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add native dialog
Date: Sun, 22 Jun 2025 04:58:48 +0000
Message-ID: <416597.rc2160222716@nixpkgs.nixlore.dev>
In-Reply-To: <416597.rc2160115794@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev> <416597.rc2160115794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597#discussion_r2160222716
X-GitHub-Login: zspher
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

@eli-schwartz this could be a distribution issue. On ubuntu, zenity is used
though, this issue also happens in EndeavorOS with zenity installed (with calibre 8.5 and installed with pacman)
