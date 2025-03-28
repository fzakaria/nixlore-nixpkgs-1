From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer-daemon: 3.9.0 -> 3.10.1
Date: Fri, 28 Mar 2025 10:52:29 +0000
Message-ID: <384992.rc2018407121@nixpkgs.nixlore.dev>
In-Reply-To: <384992.patch.c430ec374963@nixpkgs.nixlore.dev>
References: <384992@nixpkgs.nixlore.dev> <384992.patch.c430ec374963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384992#discussion_r2018407121
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -33,6 +33,8 @@ buildPythonPackage (
>      postPatch = ''
>        substituteInPlace openrazer_daemon/daemon.py \
>          --replace-fail "plugdev" "openrazer"
> +      substituteInPlace run_openrazer_daemon.py \
> +        --replace-fail "/usr" "$out"

Why do we need this? This line break my mouse detection
