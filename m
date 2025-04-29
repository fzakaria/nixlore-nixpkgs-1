From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Tue, 29 Apr 2025 12:52:07 +0000
Message-ID: <303669.rc2066272812@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc2066139351@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc2066139351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r2066272812
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -2,59 +2,157 @@
> [...]
> +        substituteInPlace plover/oslayer/linux/log_dbus.py \
> +          --replace-fail "ctypes.util.find_library('dbus-1')" "'${dbus.lib}/lib/libdbus-1.so'"
>  
> -      nativeCheckInputs = [
> -        pytest
> -        mock
> +        # https://stackoverflow.com/questions/66125129/unknownextra-error-when-installing-via-setup-py-but-not-via-pip
> +        substituteInPlace setup.cfg --replace-fail "plover.gui_qt.main [gui_qt]" "plover.gui_qt.main"

You're right, it looks like they've since fixed the `gui_qt` issue.

For future reference, this was fixed in openstenoproject/plover#1704.
