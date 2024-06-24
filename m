From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 10:13:59 +0000
Message-ID: <321521.rc1650757234@nixpkgs.nixlore.dev>
In-Reply-To: <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650757234
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp vmctl $out/bin
> +    cp -r {cmd,common,contrib,lib} $out

The program seems to have a few runtime dependencies that we should add to its `$PATH`. Upstream README seems to specify `ssh` and `socat`, but I found at least `tail`, `awk`, `cloud-localds` and `mkisofs` as well. I think `tail` (`coreutils`) might be given, but the others are probably not. Do you happen to know about any other runtime dependencies?

Remember to add the programs to args up top, as well as adding `makeWrapper` to `nativeBuildInputs` (and args)

```suggestion
    wrapProgram "$out/bin/vmctl" \
      --prefix PATH : "${lib.makeBinPath [ ssh socat gawk cloud-utils cdrtools ]}"

    cp -r {cmd,common,contrib,lib} $out
```
