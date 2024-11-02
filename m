From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 20:23:46 +0000
Message-ID: <353187.rc1826775296@nixpkgs.nixlore.dev>
In-Reply-To: <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826775296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    # composer.json.
> +    mkdir -p "$out"/share/php/kimai "$out"/bin
> +    ln -s "$out"/share/php/kimai/bin/console "$out"/bin/console
> +  '';
> +
> +  passthru.tests = {
> +    kimai = nixosTests.kimai;
> +  }

Fails to parse here

```
error: syntax error, unexpected '=', expecting ';'
       at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/ki/kimai/package.nix:49:8:
           48|
           49|   meta = {
             |        ^
           50|     description = "A web-based multi-user time-tracking application";
```

```suggestion
  };
```
