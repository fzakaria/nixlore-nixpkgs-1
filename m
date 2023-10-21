From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release.nix: remove unused withs
Date: Sat, 21 Oct 2023 17:37:38 +0000
Message-ID: <262497.rc1367771450@nixpkgs.nixlore.dev>
In-Reply-To: <262497.patch.2e4decfd990e@nixpkgs.nixlore.dev>
References: <262497@nixpkgs.nixlore.dev> <262497.patch.2e4decfd990e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262497#discussion_r1367771450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -81,8 +79,6 @@ let
>    makeSystemTarball =
>      { module, maintainers ? ["viric"], system }:
>  
> -    with import ./.. { inherit system; };
> -

Still needed for `meta.description`

```
$ nix-instantiate --eval nixos/release.nix -A containerTarball.x86_64-linux.meta.description
error: undefined variable 'stdenv'
```
