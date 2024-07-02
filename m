From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add `rocmPath` to `LD_LIBRARY_PATH` in wrapper
Date: Tue, 02 Jul 2024 21:05:56 +0000
Message-ID: <323900.rc1663170230@nixpkgs.nixlore.dev>
In-Reply-To: <323900.patch.559cffd86496@nixpkgs.nixlore.dev>
References: <323900@nixpkgs.nixlore.dev> <323900.patch.559cffd86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323900#discussion_r1663170230
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -126,6 +126,7 @@ let
>      # until these llama-cpp binaries can have their runpath patched
>      "--suffix LD_LIBRARY_PATH : '${addDriverRunpath.driverLink}/lib'"
>    ] ++ lib.optionals enableRocm [
> +    "--suffix LD_LIBRARY_PATH : '${rocmPath}'"

I think this used to be `makeLibraryPath [ rocmPath ]` (which adds the `/lib` suffix)
