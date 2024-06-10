From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Mon, 10 Jun 2024 10:09:28 +0000
Message-ID: <303669.rc1632998467@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1632998467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,37 +1,104 @@
> [...]
>  
> -    # I'm not sure why we don't find PyQt5 here but there's a similar
> -    # sed on many of the platforms Plover builds for
> -    postPatch = "sed -i /PyQt5/d setup.cfg";
> +    propagatedBuildInputs = [
> +      babel
> +      pyqt5
> +      qt5.qtwayland

We probably want to place qtwayland only in buildInputs. It will then be used by the wrapper and we don't propagate unnecessary libraries by accident.
