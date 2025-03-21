From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Fri, 21 Mar 2025 09:54:50 +0000
Message-ID: <391331.rc2007231908@nixpkgs.nixlore.dev>
In-Reply-To: <391331.patch.8a1adc82a95a@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev> <391331.patch.8a1adc82a95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#discussion_r2007231908
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
> @@ -43,6 +43,12 @@ buildPythonPackage rec {
>        --replace "--cov-report=term-missing" ""
>    '';
>  
> +  # otherwise "tests/test_inotify_c.py::test_select_fd"
> +  # fails with "OSError: [Errno 24] Too many open files"
> +  preCheck = ''
> +    ulimit -n 4096

Do the other tests open at most 2048 files?
