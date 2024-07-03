From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add `rocmPath` to `LD_LIBRARY_PATH` in wrapper
Date: Wed, 03 Jul 2024 03:35:20 +0000
Message-ID: <323900.rc1663435527@nixpkgs.nixlore.dev>
In-Reply-To: <323900.rc1663170230@nixpkgs.nixlore.dev>
References: <323900@nixpkgs.nixlore.dev> <323900.rc1663170230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323900#discussion_r1663435527
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -126,6 +126,7 @@ let
>      # until these llama-cpp binaries can have their runpath patched
>      "--suffix LD_LIBRARY_PATH : '${addDriverRunpath.driverLink}/lib'"
>    ] ++ lib.optionals enableRocm [
> +    "--suffix LD_LIBRARY_PATH : '${rocmPath}'"

Thank you! Fix is at #324206.
