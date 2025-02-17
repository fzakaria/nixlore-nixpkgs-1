From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 8.4.240320 -> 9.0sp1
Date: Mon, 17 Feb 2025 07:31:27 +0000
Message-ID: <382513.rc1957739922@nixpkgs.nixlore.dev>
In-Reply-To: <382513.patch.3e7b4c2888fb@nixpkgs.nixlore.dev>
References: <382513@nixpkgs.nixlore.dev> <382513.patch.3e7b4c2888fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382513#discussion_r1957739922
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -16,51 +15,25 @@
> [...]
> +  version = "9.0sp1";
>  
> -  src = fetchurl {
> -    inherit (srcs.${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}"))
> -      urls
> -      sha256
> -      ;
> +  src = requireFile {

Why not put this on the web archive? Having a `requireFile` means a breaking change here, which I'd like not to have.
