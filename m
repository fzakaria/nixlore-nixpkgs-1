From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-unroll: init at 0-unstable-2024-11-04
Date: Thu, 30 Jan 2025 23:02:11 +0000
Message-ID: <377968.rc1936404489@nixpkgs.nixlore.dev>
In-Reply-To: <377968.rc1936403352@nixpkgs.nixlore.dev>
References: <377968@nixpkgs.nixlore.dev> <377968.rc1936403352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377968#discussion_r1936404489
X-GitHub-Login: GaetanLepage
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

Yes, it didn't work actually. Let's keep the `substituteInPlace`.
