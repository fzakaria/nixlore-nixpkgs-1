From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 17:06:09 +0000
Message-ID: <397658.rc2073827705@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073827705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +      qt6libexec = "${qt6.qtbase}/libexec/";
> +    })
> +    (replaceVars ./0002-sundials-override-shared-object-paths.patch {
> +      inherit (fmpy.passthru) cvode;
> +    })
> +    # Upstream does not accept pull requests for legal reasons, thus a
> +    # fix is vendored here until patched by maintainer. C.f.
> +    # <https://github.com/CATIA-Systems/FMPy/pull/762>

Last Nit:
```suggestion
    # Upstream does not accept pull requests for unknown legal reasons, see:
    # https://github.com/CATIA-Systems/FMPy/blob/e45735e7968c0fb38aa46654b73fac5f250277ff/docs/contributing.md?plain=1#L60-L63
    # Thus a fix is vendored here until patched by maintainer. C.f.
    # <https://github.com/CATIA-Systems/FMPy/pull/762>
```
