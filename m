From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handlr-regex: 0.11.2 -> 0.12.0
Date: Sun, 20 Oct 2024 21:58:23 +0000
Message-ID: <348860.rc1807951820@nixpkgs.nixlore.dev>
In-Reply-To: <348860.patch.155589d54e55@nixpkgs.nixlore.dev>
References: <348860@nixpkgs.nixlore.dev> <348860.patch.155589d54e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348860#discussion_r1807951820
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handlr-regex/package.nix b/pkgs/by-name/ha/handlr-regex/package.nix
> @@ -33,12 +33,12 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
