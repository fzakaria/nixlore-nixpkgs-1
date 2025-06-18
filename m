From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 10:44:51 +0000
Message-ID: <417756.rc2154283470@nixpkgs.nixlore.dev>
In-Reply-To: <417756.rc2154248542@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev> <417756.rc2154248542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#discussion_r2154283470
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nero-umu/neroprefix.patch b/pkgs/by-name/ne/nero-umu/neroprefix.patch
> @@ -0,0 +1,11 @@
> +--- neroprefixsettings.cpp.orig	2025-06-18 12:51:30.701739072 +0300
> ++++ neroprefixsettings.cpp	2025-06-18 12:52:48.981782336 +0300
> +@@ -598,7 +598,7 @@
> +         tmpDir.mkdir("nero-manager");
> +     QProcess process;
> +     process.setWorkingDirectory(tmpDir.path()+"/nero-manager");
> +-    process.start("/usr/bin/curl", { "-o", "bridge.zip", "-L", "https://github.com/EnderIce2/rpc-bridge/releases/latest/download/bridge.zip" });
> ++    process.start(QStandardPaths::findExecutable("curl"), { "-o", "bridge.zip", "-L", "https://github.com/EnderIce2/rpc-bridge/releases/latest/download/bridge.zip" });

I think packaging that too might be too hard for me, do you have any suggestions?
