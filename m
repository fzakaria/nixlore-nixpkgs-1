From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Sun, 25 May 2025 12:32:51 +0000
Message-ID: <410377.rc2106187714@nixpkgs.nixlore.dev>
In-Reply-To: <410377.patch.8f15d6bf918b@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.patch.8f15d6bf918b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106187714
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "pymp4";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-vJ53cyqKFD00w4qoYqVBgHFiRpOOS/PgdYXRklK3e7U=";
> +  };

If we wanted to run tests, we could `fetchGitHub` from https://github.com/beardypig/pymp4/tree/v1.4.0 and use `nativeCheckInputs = [ pytestCheckHook ];` to do that. I am also new to how things are done, but "more tests" always seems good to me.
