From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Sun, 05 Jan 2025 06:00:37 +0000
Message-ID: <370574.rc1903202558@nixpkgs.nixlore.dev>
In-Reply-To: <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev> <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#discussion_r1903202558
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      libportal-gtk4
> +    ]
> +    ++ (with python3Packages; [
> +      pygobject3
> +    ]);
> +
> +  mesonFlags = [ (lib.mesonBool "network_tests" false) ];
> +

```suggestion
  dontWrapGApps = true;

  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
  
  # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
  # is skipped by `buildPythonApplication`
  # https://github.com/NixOS/nixpkgs/blob/9d4343b7b27a3e6f08fc22ead568233ff24bbbde/pkgs/development/interpreters/python/mk-python-derivation.nix#L296
  postInstallCheck = ''
    mesonCheckPhase
  '';
```
Just realized we're being double wrapped. We can avoid that by adding the GTK wrapper's args to the ones `buildPythonPackage` uses

Lets try to run the tests from Meson we have the flag for as well :p
