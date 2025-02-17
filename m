From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 8.4.240320 -> 9.0sp1
Date: Mon, 17 Feb 2025 10:02:17 +0000
Message-ID: <382513.rc1957947900@nixpkgs.nixlore.dev>
In-Reply-To: <382513.rc1957739922@nixpkgs.nixlore.dev>
References: <382513@nixpkgs.nixlore.dev> <382513.rc1957739922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382513#discussion_r1957947900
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

I think fetching from S3 is perfectly fine, yeah. You could still mirror it to the web archive too for failover in case they delete it. It's very easy, just upload the file here: https://web.archive.org/
