From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Fri, 27 Sep 2024 14:34:01 +0000
Message-ID: <335751.rc1778725578@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1778725578
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +      .${kernelName} or (throw "${kernelName} is not supported by cargo-tauri.hook");
> +
> +    # $targetDir is the path to the build artifacts (i.e., `./target/release`)
> +    installScript =
> +      {
> +        darwin = ''
> +          mv "$targetDir"/bundle/macos $out/Applications
> +        '';

To fix an issue with cinny desktop of `$out/Applications` not existing.
```suggestion
        darwin = ''
          mkdir $out
          mv "$targetDir"/bundle/macos $out/Applications
        '';
```
