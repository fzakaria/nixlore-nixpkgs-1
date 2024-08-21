From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 12:15:23 +0000
Message-ID: <336221.rc1724948646@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724912017@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724912017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724948646
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -54,18 +53,20 @@ buildDotnetModule rec {
> [...]
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
> -    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    # Make associating with nxm links work on Linux
> +    "--set APPIMAGE ${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"
>    ];
>  
> +  buildInputs = [ desktop-file-utils ];

I guess I thought `buildInputs` would populate the PATH. Thanks for clarifying! I'll revert the change.

With `writeShellApplication` I'd use `runtimeInputs`, looking at the implementation, it's doing essentially what we did before: https://github.com/NixOS/nixpkgs/blob/d26fd4748d7254b504667f8de884f6617a17e7ea/pkgs/build-support/trivial-builders/default.nix#L277

Is this the best/only way to populate the PATH? Is there any idiom of making the bin-path overridable via an extra attr passed to mkDerivation (i.e. a `runtimeInputs`)?
