From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Mon, 26 May 2025 01:40:19 +0000
Message-ID: <410377.rc2106387322@nixpkgs.nixlore.dev>
In-Reply-To: <410377.rc2106187714@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.rc2106187714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106387322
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

Ah, yeah, darn! Doesn't seem like there'd be a trivial fix; patching `construct` 2.8.8 here looks like it'd be too many lines, and there is no complete patch for `pymp4` for the updated `construct` 2.10.x.

I guess the way forward would be to complete the patch, include it here/upstream, and open a separate PR once upstream is updated? But that sounds like a lot of work...

Because the tests fail, I don't think it's worth adding to nixpkgs in its current state, sorry.
