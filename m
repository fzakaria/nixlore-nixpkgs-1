From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 21:12:41 +0000
Message-ID: <391729.rc2008338449@nixpkgs.nixlore.dev>
In-Reply-To: <391729@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2008338449
X-GitHub-Login: NickCao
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

`FileType::EXE` is used in many many other parts of the code, we would replace its value instead.
