From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Wed, 03 Jul 2024 21:05:09 +0000
Message-ID: <323744.rc1664802859@nixpkgs.nixlore.dev>
In-Reply-To: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev> <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#discussion_r1664802859
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = geo; };

```suggestion
    tests.version = testers.testVersion {
      package = geo;
      command = "${lib.getExe geo} --help";
      version = "v${version}";
    };
```
it looks like `geo` doesn't actually have a `--version` argument. we can get it from the output of `--help` instead, though
