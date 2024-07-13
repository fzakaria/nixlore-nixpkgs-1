From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 17:04:19 +0000
Message-ID: <307880.rc1676859825@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676859825
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/0001-Check-for-no_exported_symbols-linker-support.patch b/pkgs/by-name/li/libtapi/0001-Check-for-no_exported_symbols-linker-support.patch
> @@ -0,0 +1,37 @@
> [...]
> +index 62affdf..82426de 100644
> +--- a/tapi/CMakeLists.txt
> ++++ b/tapi/CMakeLists.txt
> +@@ -73,6 +73,9 @@ llvm_check_linker_flag(CXX "-Wl,-no_inits" LINKER_SUPPORTS_NO_INITS)
> + llvm_check_linker_flag(CXX "-Wl,-iosmac_version_min,13.0" LINKER_SUPPORTS_IOSMAC)
> + # MARZIPAN RENAME
> +
> ++# Older versus of ld64 (e.g., in the Darwin bootstrap) do not support this flag.

```suggestion
+# Older versions of ld64 (e.g., in the Darwin bootstrap) do not support this flag.
```
