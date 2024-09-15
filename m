From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 19:24:28 +0000
Message-ID: <342127.rc1760288823@nixpkgs.nixlore.dev>
In-Reply-To: <342127.rc1760276102@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev> <342127.rc1760276102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127#discussion_r1760288823
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -141,6 +141,7 @@ goBuild (
>      buildInputs =
>        lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
>        ++ lib.optionals enableCuda [
> +        cudaToolkit

Leaving out a necessary dependency to reduce storage usage defeats the purpose of having `ollama-cuda` in the first place. You might as well use the CPU version of `ollama` at that point.

If you can figure out how to use less space without breaking ollama when building on a separate machine or garbage collecting, I'm all for it, but correctness (keeping ollama actually working in as many situations as possible) is my primary concern.
