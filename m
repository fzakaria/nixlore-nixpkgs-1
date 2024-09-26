From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Thu, 26 Sep 2024 20:32:27 +0000
Message-ID: <344580.rc1777701126@nixpkgs.nixlore.dev>
In-Reply-To: <344580.patch.5e1e938d40e8@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev> <344580.patch.5e1e938d40e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#discussion_r1777701126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/src/plasmastyle.cpp
> ++++ b/src/plasmastyle.cpp
> +@@ -8,7 +8,7 @@ PlasmaStyle::PlasmaStyle()
> + void PlasmaStyle::setPlasmaStyle(QString plasmaStyle)
> + {
> +     styleProcess = new QProcess;
> +-    QString style = "/usr/bin/plasma-apply-desktoptheme";
> ++    QString style = "plasma-apply-desktoptheme";

We could replace this patch by just using substituteInPlace --replace-all
