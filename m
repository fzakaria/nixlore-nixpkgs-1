From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 19 Aug 2025 12:38:33 +0000
Message-ID: <415184.rc2285124352@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2283875528@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2283875528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2285124352
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  tkinter-gl,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "snappy";
> +  version = "3.2";
> +  pyproject = true;
> +

I think [that](https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2283877673) avoids issues? I tried running `nix-shell -I nixpkgs=. -p "python3.withPackages (ps: [ps.snappy])"`, then `SnapPy`, and clicking on the "SnapPy Help" button opened the documentation in my browser correctly.

Admittedly, I'm not sure if we'll enjoy the advantages of separating the documentation into its own output with [that](https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2283877673) in place. The idea is to reduce the closure size of packages that just want to use the snappy libraries, but I think the `doc` output always gets pulled in the way things are now.
