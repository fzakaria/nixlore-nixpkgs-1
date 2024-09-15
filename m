From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 19:10:19 +0000
Message-ID: <342127.rc1760276102@nixpkgs.nixlore.dev>
In-Reply-To: <342127.patch.4b8711284895@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev> <342127.patch.4b8711284895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127#discussion_r1760276102
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -141,6 +141,7 @@ goBuild (
>      buildInputs =
>        lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
>        ++ lib.optionals enableCuda [
> +        cudaToolkit

We had deleted the symlinkJoin on purpose and it had been tested around the time of merging. We specifically wish to avoid ever referring to the `symlinkJoin` because it inflates the closure size
