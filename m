From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 06:33:35 +0000
Message-ID: <312972.rc1606313261@nixpkgs.nixlore.dev>
In-Reply-To: <312972.patch.554314fea549@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev> <312972.patch.554314fea549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#discussion_r1606313261
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-MEfB2SBJN7uEwfZGoEL7DQXsr1fccdZyGyzHtNv9wow=";
> +  };
> +
> +  cargoHash = "sha256-+i+Y3MgCBVN3REmPwAjm2SiF9FJ0i05czmPKB8JtAFM=";
> +
> +  RUSTC_BOOTSTRAP = true;
> +
> +  nativeBuildInputs = [ hvm ];

```suggestion
  nativeBuildInputs = [ hvm makeWrapper ];
  postInstall = ''
    wrapProgram $out/bin/bend \
      --prefix PATH : ${lib.makeBinPath [ hvm ]}
  '';
```

Bend requires hvm at runtime. This is one way to make it available, as suggested [here](https://github.com/NixOS/nixpkgs/issues/312527#issuecomment-2118508913).

Without this, trying to run bend against a file results in this error:

```
$ bend run sum.bend
Errors:
While running hvm: No such file or directory (os error 2)
```
