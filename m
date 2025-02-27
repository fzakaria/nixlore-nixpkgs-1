From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Thu, 27 Feb 2025 21:24:38 +0000
Message-ID: <385409.rc1974356320@nixpkgs.nixlore.dev>
In-Reply-To: <385409.rc1974306704@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.rc1974306704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1974356320
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -59,6 +60,7 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    passthru.updateScript.command = [ ./update.sh ];

Ahhh I see, I missed the `VERGEN_BUILD_DATE` variable. Maybe `--subpackage` would help?

```
  -s SUBPACKAGE, --subpackage SUBPACKAGE
                        Attribute of a subpackage that nix-update should try to update hashes for
```

It's probably not worth the effort. Thanks for checking this though!
