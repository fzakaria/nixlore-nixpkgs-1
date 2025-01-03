From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Fri, 03 Jan 2025 16:55:43 +0000
Message-ID: <370650.rc1901980217@nixpkgs.nixlore.dev>
In-Reply-To: <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev> <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#discussion_r1901980217
X-GitHub-Login: Ma27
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

Wdym with temporarily? Do you have any plans for changing that?
Also, if it's only the paths that have changed as claimed in the commit message, why not update those?
