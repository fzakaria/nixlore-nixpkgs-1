From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Tue, 21 Apr 2026 18:51:18 +0000
Message-ID: <419593.rc3119672468@nixpkgs.nixlore.dev>
In-Reply-To: <419593.patch.364c7e06000f@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.patch.364c7e06000f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r3119672468
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12346,6 +12346,7 @@ self: super: with self; {
>  
>    plover = callPackage ../development/python-modules/plover {
>      inherit (pkgs.libsForQt5) wrapQtAppsHook;
> +    pyqt = self.pyqt5;

`pyqt5` and `pyqt6` provide separate modules (`PyQt5` and `PyQt6`) and are not interoperable.
We should use the `pyqt5` parameter directly unless `plover` accepts both of `pyqt5` and `pyqt6`.
