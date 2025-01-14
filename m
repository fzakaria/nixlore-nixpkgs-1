From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager-qt: fix detecting inserted yubikey and mark as insecure
Date: Tue, 14 Jan 2025 18:54:22 +0000
Message-ID: <372205.rc1915446691@nixpkgs.nixlore.dev>
In-Reply-To: <372205.rc1909871977@nixpkgs.nixlore.dev>
References: <372205@nixpkgs.nixlore.dev> <372205.rc1909871977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372205#discussion_r1915446691
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff b/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/ykman-gui/py/yubikey.py	2025-01-08 19:44:12.520364702 +0100
> +@@ -50,12 +50,8 @@
> + if int(ykman_v.split(".")[0] ) > 4:
> +     from yubikit.support import get_name
> +     from ykman.device import list_all_devices, scan_devices
> +-    from ykman.otp import (
> +-    _PrepareUploadFailed as PrepareUploadFailed
> +-    , _prepare_upload_key as prepare_upload_key, generate_static_pw)

Thank you, fixed.
