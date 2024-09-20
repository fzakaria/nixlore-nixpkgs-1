From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench-ai: init at 1.1.0
Date: Fri, 20 Sep 2024 17:29:58 +0000
Message-ID: <343152.rc1768957890@nixpkgs.nixlore.dev>
In-Reply-To: <343152.rc1767984323@nixpkgs.nixlore.dev>
References: <343152@nixpkgs.nixlore.dev> <343152.rc1767984323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343152#discussion_r1768957890
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geekbench-ai/package.nix b/pkgs/by-name/ge/geekbench-ai/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  libgcc,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "geekbench-ai";
> +  version = "1.1.0";
> +
> +  src = fetchzip {

`fetchzip` is meant for fetching a compressed file from a URL, and then extracting it:

> The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.

- https://ryantm.github.io/nixpkgs/builders/fetchers/

Generally, the `src` attribute points to a directory containing source files. While the default `unpackPhase` does mean that `src` is correctly unpacked, I strongly prefer using `fetchzip` where possible for consistency. If you would like to block on this, I will get a second opinion before changing it.
