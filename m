From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Sat, 04 Jan 2025 16:06:40 +0000
Message-ID: <370650.rc1903119780@nixpkgs.nixlore.dev>
In-Reply-To: <370650.rc1901980217@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev> <370650.rc1901980217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#discussion_r1903119780
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -78,15 +78,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> -  disabledTestPaths = [
> -    # QObject::connect: No such signal QPlatformNativeInterface::systemTrayWindowChanged(QScreen*)
> -    "tests/test_excludes.py"
> -    "tests/integration"
> -    "tests/unit"
> -  ];
> +  doCheck = false; # Temporarily disable tests

ohh my bad i get it, they changed the file structure and i was getting those errors due to testing them in x86 machine, those errors occurred due to darwin specific test
