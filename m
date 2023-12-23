From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 03:15:00 +0000
Message-ID: <276158.rc1435453202@nixpkgs.nixlore.dev>
In-Reply-To: <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435453202
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  subPackages = ".";
> +  CGO_ENABLED = 0;
> +  ldflags = [ "-s" "-w" ];
> +  nativeBuildInputs = with pkgs; [ makeWrapper ];
> +  allowGoReference = true;
> +  postInstall = ''
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${
> +      lib.makeBinPath (with pkgs; [ go ])

```suggestion
  nativeBuildInputs = [ makeWrapper ];
  allowGoReference = true;
  # add a comment about needing go at runtime
  postInstall = ''
    wrapProgram $out/bin/${pname} --prefix PATH : ${
      lib.makeBinPath [ go ]
```
instead of passing pkgs we pass the attributes directly and callPackage will do the rest.
