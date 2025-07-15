From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 22:30:48 +0000
Message-ID: <425530.rc2208834209@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc2208742749@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc2208742749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208834209
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-RCViLK66/NnU/8rAnkjTOJhGw+SuvMnwMk6JRnylGdM=";
> +    fetchSubmodules = true;
> +    deepClone = true;
> +  };
> +
> +  build-system = [
> +    setuptools

> So ultimately, `build-system` and `nativeBuildInputs` map to the same functionalities in the build process. `build-system` is more of a newer variant for Python packages. We can do it this way if you like: Please find at least one more person by the end of the week who sees it the same way you do – @emaryn seems to share your view – and then I'll change it. At this point, I would just like to have a little certainty, as this is the first time that someone wants to have `nativeBuildInputs` in a Python package declaration, that I've written.

I think just using `build-system` is fine.
