From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-unroll: init at 0-unstable-2024-11-04
Date: Thu, 30 Jan 2025 23:00:35 +0000
Message-ID: <377968.rc1936403352@nixpkgs.nixlore.dev>
In-Reply-To: <377968.patch.4614fc3c9d2c@nixpkgs.nixlore.dev>
References: <377968@nixpkgs.nixlore.dev> <377968.patch.4614fc3c9d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377968#discussion_r1936403352
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 unroll $out/bin/unroll
> +    wrapProgram $out/bin/unroll \
> +      --prefix PATH : ${
> +        lib.makeBinPath [

This is actually not 100% equivalent to nix-shell, if I remember correctly. I will check if the script still works.
