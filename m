From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Wed, 11 Jun 2025 21:55:43 +0000
Message-ID: <411848.rc2141177358@nixpkgs.nixlore.dev>
In-Reply-To: <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev> <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2141177358
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    let
> +      linuxHash = "1r80h82jnhjqmwyb1wpcnb4jfxkxbigahbfl1p7vr39igigqii22";
> +      darwinHash = "0hmivhk3ism7pdinf1453cz53bw0mq1zh9ahjcqv2v3pfb6kvvlh";
> +    in
> +    {
> +      x86_64-linux = fetchurl {
> +        url = "https://github.com/mandiant/capa/releases/download/v${version}/capa-v${version}-linux.zip";
> +        sha256 = "${linuxHash}";

Can you use the newer SRI hash instead of `sha256` here? Also you can directly set `a = b` instead of `a = "${b}"`! (Same for the others)
