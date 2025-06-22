From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add native dialog
Date: Sun, 22 Jun 2025 07:40:46 +0000
Message-ID: <416597.rc2160252257@nixpkgs.nixlore.dev>
In-Reply-To: <416597.rc2160115794@nixpkgs.nixlore.dev>
References: <416597@nixpkgs.nixlore.dev> <416597.rc2160115794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416597#discussion_r2160252257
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

I'm sorry about that. I just reread the documentation for getattr.
I'm just very confused. 

I tried fixing the issue by patching calibre to fix this but my patch isn't really a good idea and a hacky solution. Added to that I had the impulsive decision of making a PR to calibre main without really understanding the whole scope of the problem. Again, I am sorry for asking stupid questions and making stupid conclusions.

If you allow me this question, the main problem that I have is that in Ubuntu using the calibre installer script from calibre-web and zenity is installed. When I trigger the file dialog (click on add books) in Ubuntu, a gnome window appears and (when XDG_CURRENT_DESKTOP=KDE a kde window appears). 

And when I set the same in NixOS (gnome NixOS), I don't get a gnome dialog and instead get the generic QT dialog.
