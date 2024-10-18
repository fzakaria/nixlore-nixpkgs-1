From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.20.1 -> 8.21.0
Date: Fri, 18 Oct 2024 20:11:51 +0000
Message-ID: <348923.rc1806973799@nixpkgs.nixlore.dev>
In-Reply-To: <348923.rc1803175876@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev> <348923.rc1803175876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923#discussion_r1806973799
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
> @@ -44,6 +45,8 @@ buildGoModule rec {
>      command = "${pname} version";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

> Manually updating gitleaks with `nix-update` adds the changelog and the diff to the commit message which also forms the content for the PR description.

Thanks, I didn't know this! This is the first I'm hearing that we should run `nix-update` directly. Could you point me to the documentation that explains how to use it? All I see [in the README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#how-are-update-scripts-executed) is this note, which explicitly says to run `update.nix`:

> Update scripts are to be invoked by the [automatic package update script](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix). You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it.

`nix-update` is mentioned in passing ("A common pattern is to use the [`nix-update-script`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nix-update/nix-update-script.nix) attribute provided in Nixpkgs, which runs [`nix-update`](https://github.com/Mic92/nix-update)"), but it doesn't explain how to run `nix-update` yourself or recommend doing so.

I'm happy to run `nix-update` directly if that's the new recommendation, but I can't find any documentation to corroborate this.
