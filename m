From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Sun, 09 Mar 2025 10:52:12 +0000
Message-ID: <388332.rc1986289861@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1986289861
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --prefix PATH : ${ lib.makeBinPath [ chromaprint ]}
> +  '';
> +
> +  vendorHash = "sha256-7hRezOBcjB2wsx/SwV519wg3Azh+0kHMcAoc9aYPM3A=";
> +  doCheck = true;
> +  checkFlags = [
> +    "-skip=TestMain_Scan|TestMain_Compare"
> +  ];

This is a very minor nitpick, but I’d suggest to re‐order the attributes a little.

```suggestion
  vendorHash = "sha256-7hRezOBcjB2wsx/SwV519wg3Azh+0kHMcAoc9aYPM3A=";
  
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ chromaprint ];

  doCheck = true;
  checkFlags = [
    "-skip=TestMain_Scan|TestMain_Compare"
  ];

  postInstall = ''
    wrapProgram $out/bin/soundalike \
      --prefix PATH : ${ lib.makeBinPath [ chromaprint ]}
  '';
```
