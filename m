From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sat, 03 May 2025 23:44:00 +0000
Message-ID: <403889.rc2072485225@nixpkgs.nixlore.dev>
In-Reply-To: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072485225
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +        patchelf --set-interpreter ${glibc}/lib/ld-linux-x86-64.so.2 oakctl
> +        patchelf --set-rpath $out/lib oakctl
> +
> +        chmod -w+x oakctl
> +
> +        cp oakctl $out/bin/oakctl
> +      '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    install -m 0755 $src $out/bin/oakctl
    
    runHook postInstall
  '';
  
  postFixup = if stdenv.isLinux then ''
    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/oakctl
  '' else "";
```

Unsure if anything else is needed for Darwin. But since there is no `lib` directory, I guess not.
