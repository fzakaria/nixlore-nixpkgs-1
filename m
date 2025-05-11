From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firedrake: init at 2025.4.0.post0
Date: Sun, 11 May 2025 21:51:28 +0000
Message-ID: <406239.rc2083629646@nixpkgs.nixlore.dev>
In-Reply-To: <406239.rc2083627780@nixpkgs.nixlore.dev>
References: <406239@nixpkgs.nixlore.dev> <406239.rc2083627780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406239#discussion_r2083629646
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +  # run official smoke tests
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    make check
> +
> +    runHook postCheck
> +  '';

For python packages, explicitly declare checkPhase (which will be actually installCheckPhase) is needed for thouse packages does not use a pytestCheckHook.

I tried to remove these lines, and no make check happend.
