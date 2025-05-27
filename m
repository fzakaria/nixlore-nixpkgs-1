From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 09:09:00 +0000
Message-ID: <410840.rc2108660819@nixpkgs.nixlore.dev>
In-Reply-To: <410840.patch.13b813546c51@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev> <410840.patch.13b813546c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#discussion_r2108660819
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch b/pkgs/by-name/ne/nekoray/nixos-disable-setuid-request.patch
> @@ -0,0 +1,60 @@
> [...]
> ++        QString path = QStandardPaths::findExecutable("nekobox_core");
> ++        if (!path.isEmpty()) {
> ++            return path;
> ++        } else {
> ++            auto fn = QApplication::applicationDirPath() + "/nekobox_core";
> ++            auto fi = QFileInfo(fn);
> ++            if (fi.isSymLink()) return fi.symLinkTarget();
> ++            return fn;

A bit of a nitpick, but you could shorten this patch by not putting this part into an `else`, since we return at the end of the `if` anyways.
