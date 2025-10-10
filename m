From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Fri, 10 Oct 2025 08:08:15 +0000
Message-ID: <365890.rc2418854588@nixpkgs.nixlore.dev>
In-Reply-To: <365890.patch.70741d83804d@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.patch.70741d83804d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r2418854588
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -186,6 +186,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
>  
> +    (fetchpatch {
> +      url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff";

Can we fetch from Xenbits instead?
