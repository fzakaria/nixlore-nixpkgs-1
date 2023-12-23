From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: 10.0.8 -> 10.0.9
Date: Sat, 23 Dec 2023 06:44:32 +0000
Message-ID: <275934.rc1435505033@nixpkgs.nixlore.dev>
In-Reply-To: <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
References: <275934@nixpkgs.nixlore.dev> <275934.patch.8fec2c0ae763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275934#discussion_r1435505033
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -1,101 +1,100 @@
> [...]
> +      patchelf --shrink-rpath $out/lib/*.so
> +
> +      patchelf --set-rpath "${libPath}" $out/lib/libPharoVMCore.so
> +      ln -s "${libgit2}/lib/libgit2.so" $out/lib/libgit2.so.1.1
> +      wrapProgram "$out/bin/pharo" --set LD_LIBRARY_PATH "${libPath}"
> +    '';
> +
> +    meta = with lib; {

Get rid of "with lib", it's not needed.
