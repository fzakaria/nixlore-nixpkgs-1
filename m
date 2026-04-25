From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Sat, 25 Apr 2026 11:21:26 +0000
Message-ID: <419593.rc3141869865@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc3119672468@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc3119672468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r3141869865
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

Now I see why you add the `pyqt` and `wrapQtAppsHook` parameters. That enables `python3Packages.plover-dev` to reuse `python3Packages.plover`'s logic via overriding.

I'm going to consult Python/by-name people about this pattern.
