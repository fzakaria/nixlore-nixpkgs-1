From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neargye-semver: init at 0.3.1
Date: Sat, 26 Apr 2025 11:24:42 +0000
Message-ID: <393018.rc2061264806@nixpkgs.nixlore.dev>
In-Reply-To: <393018.rc2059940993@nixpkgs.nixlore.dev>
References: <393018@nixpkgs.nixlore.dev> <393018.rc2059940993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393018#discussion_r2061264806
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neargye-semver/002-remove-hunter.patch b/pkgs/by-name/ne/neargye-semver/002-remove-hunter.patch
> @@ -0,0 +1,66 @@
> [...]
> + endif()
> +@@ -19,7 +20,8 @@ if(XLINK_ENABLE_LIBUSB)
> +     if(XLINK_LIBUSB_LOCAL)
> +         add_subdirectory("${XLINK_LIBUSB_LOCAL}" "${CMAKE_CURRENT_BINARY_DIR}/libusb" EXCLUDE_FROM_ALL)
> +     elseif(NOT XLINK_LIBUSB_SYSTEM)
> +-        find_package(usb-1.0 ${_QUIET} CONFIG REQUIRED HINTS "${CMAKE_CURRENT_LIST_DIR}/libusb")
> ++            find_package(PkgConfig REQUIRED)
> ++            pkg_check_modules(libusb REQUIRED libusb-1.0)

Sorry it's not. Got it in during rebase squash. Removed.
