From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Fri, 14 Mar 2025 21:28:21 +0000
Message-ID: <388332.rc1996310143@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1996310143
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # soundalike depends on fpcalc (chromparint) at runtime, so we
> +  # need to use wrapProgram to make it available
> +  postInstall = ''
> +    wrapProgram $out/bin/soundalike \
> +      --prefix PATH : ${lib.makeBinPath [ chromaprint ]}
> +  '';
> +

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "-version";
  doInstallCheck = true;
```
Now that the version is printed correctly we could also test for it.
