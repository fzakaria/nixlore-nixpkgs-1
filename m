From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Thu, 13 Jun 2024 18:27:02 +0000
Message-ID: <319591.rc1638708710@nixpkgs.nixlore.dev>
In-Reply-To: <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.patch.ea615cc6ccb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1638708710
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    '';
> +
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -r * $out
> +    '';

phases should (almost always) run their pre- and post- hooks

```suggestion
    patchPhase = ''
      runHook prePatch
    
      cd ext
      unzip -o fatfs-0.9-patched.zip
      cd ..
      
      runHook postPatch
    '';

    dontBuild = true;

    installPhase = ''
      runHook preInstall
    
      mkdir -p $out
      cp -r * $out
      
      runHook postInstall
    '';
```
