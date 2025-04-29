From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Tue, 29 Apr 2025 11:42:22 +0000
Message-ID: <303669.rc2066139351@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r2066139351
X-GitHub-Login: KoviRobi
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

Looks like this is actually already done in 4.0.1 -- but given just updating 4.0.1 also has https://github.com/openstenoproject/plover/pull/1716/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R5 which breaks install, perhaps just keep it as 4.0.0, and get this landed sooner than later? Given 4.0.1 also upgrades to pyside6 so it could come with some changes to support Qt6, which would further delay this.

(Sorry this review is taking so long, I think it's just life getting in the way of everyone, not having much time)
