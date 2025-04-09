From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sip: Fixed non-deterministic timestamps in wheel files
Date: Wed, 09 Apr 2025 11:55:18 +0000
Message-ID: <397335.rc2035208438@nixpkgs.nixlore.dev>
In-Reply-To: <397335.r2753210280@nixpkgs.nixlore.dev>
References: <397335@nixpkgs.nixlore.dev> <397335.r2753210280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397335#discussion_r2035208438
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/pyqt5-deterministic-record.patch b/pkgs/development/python-modules/pyqt/pyqt5-deterministic-record.patch
> @@ -0,0 +1,12 @@
> +--- a/mk_distinfo.py	2025-04-08 21:53:47
> ++++ b/mk_distinfo.py	2025-04-08 21:54:13
> +@@ -37,6 +37,9 @@
> + installed = installed_f.read().strip().split('\n')
> + installed_f.close()
> + 
> ++# Sort the list for deterministic ordering
> ++installed.sort()

Nice - I was going to ask you to propose this upstream but looking at https://pypi.org/project/PyQt5 / https://www.riverbankcomputing.com/software/pyqt/ it doesn't seem this project is welcoming contributions.
