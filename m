From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 18 Dec 2024 08:37:50 +0000
Message-ID: <320783.rc1889827695@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874117520@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874117520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1889827695
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +              extra_objects = ["${grammarDrv}/parser"],
> +              extra_compile_args=(
> +                ["-std=c11"] if system() != 'Windows' else []
> +              ),
> +              define_macros=[
> +                # Define python limited API for compatibility.
> +                # https://docs.python.org/3/c-api/stable.html#c.Py_LIMITED_API
> +                ("Py_LIMITED_API", "0x03080000"),

I decided to remove `Py_LIMITED_API`, since we control both the build and runtime environments (using shells), so there's no need to enforce forward compatibility through the limited API.
