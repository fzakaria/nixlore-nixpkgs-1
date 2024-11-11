From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2024.9.0 -> 2024.10.2
Date: Mon, 11 Nov 2024 20:08:14 +0000
Message-ID: <353215.rc1837141704@nixpkgs.nixlore.dev>
In-Reply-To: <353215.patch.8d86649551b2@nixpkgs.nixlore.dev>
References: <353215@nixpkgs.nixlore.dev> <353215.patch.8d86649551b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353215#discussion_r1837141704
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch b/pkgs/by-name/bi/bitwarden-desktop/writable-electron-binary.patch
> @@ -0,0 +1,10 @@
> +--- result/apps/desktop/scripts/after-pack.js	1970-01-01 01:00:01.000000000 +0100
> ++++ source/apps/desktop/scripts/after-pack.js	2024-11-02 21:38:58.691351376 +0100
> +@@ -126,6 +126,7 @@
> +     : context.packager.appInfo.productFilename; // .toLowerCase() to accomodate Linux file named `name` but productFileName is `Name` -- Replaces '-dev' because on Linux the executable name is `name` even for the DEV builds
> + 
> +   const electronBinaryPath = path.join(context.appOutDir, `${executableName}${ext}`);
> ++  fse.chmodSync(electronBinaryPath, "755");

Since we don’t end up using this Electron anyway afaik (since our `bin/bitwarden` wraps `lib.getExe "electron"`), perhaps we should just early `return false` or something to bypass the whole thing?
