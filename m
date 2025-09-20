From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Sat, 20 Sep 2025 10:28:50 +0000
Message-ID: <406745.rc2365576934@nixpkgs.nixlore.dev>
In-Reply-To: <406745.rc2360152434@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev> <406745.rc2360152434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#discussion_r2365576934
X-GitHub-Login: FliegendeWurst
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

The build process create a whole bunch of binaries starting with `llama-`, I don't know which one is considered the "main" program. Probably `llama-cli`, if I had to guess.

Also, at the moment none of the other binaries are installed, since I don't really know what package consumers would expect.
