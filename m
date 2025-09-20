From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Sat, 20 Sep 2025 10:45:00 +0000
Message-ID: <406745.rc2365580768@nixpkgs.nixlore.dev>
In-Reply-To: <406745.rc2360152434@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.rc2360152434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2365580768
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitnet/package.nix b/pkgs/by-name/bi/bitnet/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} $out/lib/* $out/bin/*
> +    wrapProgram $out/bin/llama-cli \
> +      --add-flags "-m ${modelRepo}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

If there are multiple binaries, I guess it's better not to have one. Thanks!
