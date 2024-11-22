From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: update to new darwin SDK pattern
Date: Fri, 22 Nov 2024 17:01:54 +0000
Message-ID: <357745.rc1854298173@nixpkgs.nixlore.dev>
In-Reply-To: <357745.patch.ed8e72640cb2@nixpkgs.nixlore.dev>
References: <357745@nixpkgs.nixlore.dev> <357745.patch.ed8e72640cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357745#discussion_r1854298173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -10,15 +16,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [autoreconfHook];
> -  buildInputs = [ApplicationServices];
> -  configureFlags = [
> -    "--with-macosx-sdk=/homeless-shelter"
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;

Are you sure this is necessary? It does not look like it uses any macOS 11 APIs, so `buildInputs` should be able to be omitted entirely.
