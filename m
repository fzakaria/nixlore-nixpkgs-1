From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 04:06:41 +0000
Message-ID: <318647.rc1632545274@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632545274
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,53 @@ buildDotnetModule rec {
> [...]
> +
> +    # Don't include upstream's 7zz binary; we use the nixpkgs version
> +    "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"
> +  ];
> 
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}"
> +    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"

Would it be enough to just list `desktop-file-utils` in `runtimeDeps`, instead of explicitly adding them to the PATH here?

Runtime dpes all end up on the PATH anyway, right?
