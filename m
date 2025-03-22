From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Sat, 22 Mar 2025 11:48:11 +0000
Message-ID: <391729.rc2008755243@nixpkgs.nixlore.dev>
In-Reply-To: <391729.rc2008338449@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.rc2008338449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008755243
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/find-pkexec-in-path.patch b/pkgs/by-name/mi/miktex/find-pkexec-in-path.patch
> @@ -0,0 +1,35 @@
> [...]
> +index 88fc3e7ae..6b2418f35 100644
> +--- a/Programs/MiKTeX/Console/Qt/mainwindow.cpp
> ++++ b/Programs/MiKTeX/Console/Qt/mainwindow.cpp
> +@@ -700,14 +700,19 @@ void MainWindow::RestartAdminWithArguments(const vector<string>& args)
> + #else
> +   PathName frontend;
> +   CommandLineBuilder cmd;
> +-  if (session->FindFile("pkexec", FileType::EXE, frontend))

 Miktex will search exectables in "GetMyPrefix(true)/bin".
 The path evalutate to "/usr/bin" in FHS style linux distrubution, compared to "/nix/store/.../bin" in NixOS.
 As a result, miktex will fail to find e.g. 'pkexec','ksudo','gksu' under /run/wrappers/bin in NixOS.
 I fix this by adding the PATH environment variable to exectables' search path.
 
 Or shall we just replace pkexec wiht  '/run/wrappers/bin/pkexec' in NixOS,
 As far as i know from the souce code by greping `FindFile("` , 'pkexec', 'kdesu','gksu' are the only problematic case in NixOS.
