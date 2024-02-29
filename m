From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: add support for wrapping
Date: Thu, 29 Feb 2024 06:10:35 +0000
Message-ID: <291854.rc1507060173@nixpkgs.nixlore.dev>
In-Reply-To: <291854.rc1506871291@nixpkgs.nixlore.dev>
References: <291854@nixpkgs.nixlore.dev> <291854.rc1506871291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291854#discussion_r1507060173
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -18,15 +27,21 @@ rec {
> [...]
>      in
>  
>      pkgs.runCommandLocal name (
> -      lib.optionalAttrs (nameOrPath == "/bin/${name}") {
> +      {
> +        inherit makeWrapperArgs;
> +        nativeBuildInputs = [
> +          makeWrapper

probably yes. done
