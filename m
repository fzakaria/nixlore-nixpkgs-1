From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: find system toolchain on macOS Sonoma and earlier
Date: Tue, 19 Nov 2024 14:24:49 +0000
Message-ID: <357132.rc1848461340@nixpkgs.nixlore.dev>
In-Reply-To: <357132.patch.82a00b78e4e5@nixpkgs.nixlore.dev>
References: <357132@nixpkgs.nixlore.dev> <357132.patch.82a00b78e4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357132#discussion_r1848461340
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch b/pkgs/by-name/xc/xcbuild/patches/Use-system-toolchain-for-usr-bin.patch
> @@ -12,12 +11,17 @@ index 9d6d4576d7..73aabc3d42 100644
> [...]
> 
> -+#define SYSTEM_DEVELOPER_DIR "/private/var/select/developer_dir"
> ++namespace {
> ++  const std::vector<const std::string> kSystemDeveloperDirs = {
> ++    "/private/var/select/developer_dir",
> ++    "/private/var/db/xcode_select_link"
> ++  };
> ++}

I wonder whether we could get away with (ab)using `__builtin_available` to do the check based on the runtime version, but this is also fine (especially if the old link could remain and continue working after an upgrade).
