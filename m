From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add coreutils, gnugrep in wrapper for some scripts of firejail
Date: Mon, 15 Apr 2024 15:06:04 +0000
Message-ID: <304254.rc1565952053@nixpkgs.nixlore.dev>
In-Reply-To: <304254.patch.b22c3951f5e5@nixpkgs.nixlore.dev>
References: <304254@nixpkgs.nixlore.dev> <304254.patch.b22c3951f5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304254#discussion_r1565952053
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -32,6 +34,7 @@ let
>      "--prefix" "XDG_DATA_DIRS" ":" "${hicolor-icon-theme}/share"
>      "--prefix" "GST_PLUGIN_SYSTEM_PATH_1_0" ":"
>        "${lib.makeSearchPath "lib/girepository-1.0" unwrapped.gst_packages}"
> +    "--suffix" "PATH" ":" "${lib.makeBinPath [ coreutils ]}"

From the error log that was provided in the issue, it is also likely that  `gnugrep` is needed.
