From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 01:14:31 +0000
Message-ID: <349169.rc1803980022@nixpkgs.nixlore.dev>
In-Reply-To: <349169.patch.5287eab07efe@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.patch.5287eab07efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1803980022
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    # Ensure it is executable
> +    chmod +x $out/bin/nixedit
> +
> +    # Wrap nixedit to include the necessary dependencies in PATH
> +    wrapProgram $out/bin/nixedit --prefix PATH : \
> +      "${lib.makeBinPath finalAttrs.buildInputs}"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mv src/nixedit.sh nixedit
    installBin nixedit
    
    runHook postInstall
  '';
  
  postFixup = ''
    wrapProgram $out/bin/nixedit \
      --prefix PATH : "${lib.makeBinPath finalAttrs.buildInputs}"
  '';
```
