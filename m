From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: 11.5.5 -> 12.3.1
Date: Thu, 01 May 2025 16:04:07 +0000
Message-ID: <402709.rc2070454095@nixpkgs.nixlore.dev>
In-Reply-To: <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
References: <402709@nixpkgs.nixlore.dev> <402709.patch.441ea5a9f427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402709#discussion_r2070454095
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -75,10 +79,10 @@ buildDotnetModule rec {
>    '';
>  
>    meta = {
> -    changelog = "https://github.com/rmcrackan/Libation/releases/tag/${src.rev}";
> +    changelog = "https://github.com/rmcrackan/Libation/releases/tag/v${version}";

In these cases I'd usually use `src.tag`.

I know that in the mass package migration from rev to tag, `meta.changelog` was not migrated to `src.tag`, but to whatever `src.tag` was set to, in this case `"v${version}"`.

I don't really agree that this is better.

The `releases/tag/` endpoint needs the tag, why not specify the tag directly?

Anyways: if you have strong feelings about this, fine, but otherwise I'd want to have it as `src.tag`
