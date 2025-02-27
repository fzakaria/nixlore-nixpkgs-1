From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Thu, 27 Feb 2025 20:38:39 +0000
Message-ID: <385409.rc1974306704@nixpkgs.nixlore.dev>
In-Reply-To: <385409.patch.a77350764593@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.patch.a77350764593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1974306704
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -59,6 +60,7 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    passthru.updateScript.command = [ ./update.sh ];

I think you can replace this with `nix-update-script` and remove the `update.sh` entirely:

```suggestion
  passthru.updateScript = nix-update-script { };
```
