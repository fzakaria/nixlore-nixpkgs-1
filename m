From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Wed, 26 Jun 2024 23:45:53 +0000
Message-ID: <322773.rc1655644181@nixpkgs.nixlore.dev>
In-Reply-To: <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev> <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#discussion_r1655644181
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postBuildHook = "a2x --doctype manpage --format manpage man/metadata.1.adoc";
> +  postInstallHook = ''
> +    mkdir -p $out/share/man
> +    cp man/metadata.1 $out/share/man/
> +  '';
> +
> +  # Run-time AND build-time
> +  BuildInputs = [ ffmpeg libavutil ];

```suggestion
  buildInputs = [ ffmpeg libavutil ];
```

- There is no package called `libavutil` in nixpkgs
- `buidInputs` should be lowercase. 
- Explanation not needed, maintainers should know what this does.
