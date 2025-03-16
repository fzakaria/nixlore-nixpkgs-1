From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Sun, 16 Mar 2025 05:50:49 +0000
Message-ID: <389602.rc1997491214@nixpkgs.nixlore.dev>
In-Reply-To: <389602.rc1994991370@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.rc1994991370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r1997491214
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch b/pkgs/kde/gear/kio-extras/add-nixos-man-db-config-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +index a2fb6dbf5..cb6f373bc 100644
> +--- a/man/kio_man.cpp
> ++++ b/man/kio_man.cpp
> +@@ -868,6 +868,8 @@ void MANProtocol::constructPath(QStringList &constr_path, QStringList constr_cat
> +         mc.setFileName("/etc/manpath.config"); // SuSE, Debian
> +     if (!mc.exists())
> +         mc.setFileName("/etc/man.config"); // Mandrake
> ++    if (!mc.exists())

Yeah, the indirection is a little weird, but a lot of things already go through /etc, no need to try and shortcut it.
