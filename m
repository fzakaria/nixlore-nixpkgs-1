From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Thu, 07 Aug 2025 18:33:03 +0000
Message-ID: <423662.rc2261131497@nixpkgs.nixlore.dev>
In-Reply-To: <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev> <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#discussion_r2261131497
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -2,22 +2,33 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/tv \
> +      --prefix PATH : ${lib.makeBinPath extraPackages}
> +  '';
> +
> +  doCheck = false;

```suggestion
  # TODO(@getchoo): Investigate selectively disabling some tests, or fixing them
  # https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941
  doCheck = false;
```
