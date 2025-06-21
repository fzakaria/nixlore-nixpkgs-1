From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-master-ai: add missing dependency
Date: Sat, 21 Jun 2025 16:09:17 +0000
Message-ID: <418542.rc2160073921@nixpkgs.nixlore.dev>
In-Reply-To: <418542.rc2160069178@nixpkgs.nixlore.dev>
References: <418542@nixpkgs.nixlore.dev> <418542.rc2160069178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418542#discussion_r2160073921
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-master-ai/package.nix b/pkgs/by-name/ta/task-master-ai/package.nix
> @@ -19,6 +21,15 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/task-master \
> +      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"

I didn't know this :open_mouth:

Is it new ?

Should i change all packages that i maintain ?
