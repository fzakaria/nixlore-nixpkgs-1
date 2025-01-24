From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager-qt: fix detecting inserted yubikey and mark as insecure
Date: Fri, 24 Jan 2025 13:24:51 +0000
Message-ID: <372205.rc1928674556@nixpkgs.nixlore.dev>
In-Reply-To: <372205.patch.b7de017cc693@nixpkgs.nixlore.dev>
References: <372205@nixpkgs.nixlore.dev> <372205.patch.b7de017cc693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372205#discussion_r1928674556
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff b/pkgs/tools/misc/yubikey-manager-qt/remove-upload-import.diff
> @@ -0,0 +1,16 @@
> [...]
> +@@ -50,12 +50,10 @@
> + if int(ykman_v.split(".")[0] ) > 4:
> +     from yubikit.support import get_name
> +     from ykman.device import list_all_devices, scan_devices
> +-    from ykman.otp import (
> +-    _PrepareUploadFailed as PrepareUploadFailed
> +-    , _prepare_upload_key as prepare_upload_key, generate_static_pw)
> ++    from ykman.otp import (generate_static_pw)

You can drop the unnecessary parenthesis
```suggestion
+    from ykman.otp import generate_static_pw
```
