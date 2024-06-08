From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castxml: unbreak binary by adding llvm to buildInputs
Date: Sat, 08 Jun 2024 01:29:44 +0000
Message-ID: <318140.rc1631810597@nixpkgs.nixlore.dev>
In-Reply-To: <318140.patch.fff1d11f45b7@nixpkgs.nixlore.dev>
References: <318140@nixpkgs.nixlore.dev> <318140.patch.fff1d11f45b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318140#discussion_r1631810597
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
> @@ -66,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postCheck
>    '';
>  
> +  passthru.tests = testers.testVersion {

need to add `testers` as an input at the top of the file.
