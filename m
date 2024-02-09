From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hifiscan: init at 1.5.2
Date: Fri, 09 Feb 2024 18:07:15 +0000
Message-ID: <285560.rc1484651147@nixpkgs.nixlore.dev>
In-Reply-To: <285560.rc1475028489@nixpkgs.nixlore.dev>
References: <285560@nixpkgs.nixlore.dev> <285560.rc1475028489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285560#discussion_r1484651147
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hifiscan/package.nix b/pkgs/by-name/hi/hifiscan/package.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, python3Packages
> +, fetchPypi
> +}:
> +let
> +  inherit (python3Packages) numpy sounddevice pyqt6 pyqt6-sip pyqtgraph;
> +
> +  eventkit = let

I think it makes sense to leave the `hifiscan` program in `by-name`, but the python module might be used by other programs so it should at least be exposed in the global package set somehow. At the moment, `by-name` doesn't include python libraries, only applications, so maybe you could move `eventkit` to a new file at `pkgs/development/python-modules/eventkit/default.nix`?
