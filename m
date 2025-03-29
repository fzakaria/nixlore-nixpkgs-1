From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Sat, 29 Mar 2025 08:38:39 +0000
Message-ID: <393891.rc2019753899@nixpkgs.nixlore.dev>
In-Reply-To: <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev> <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#discussion_r2019753899
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -33,6 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      maintainers = [ maintainers.uku3lig ];
>      mainProgram = "winediscordipcbridge";
> -    platforms = [ "i686-windows" ];
> +    platforms = if darwinSupport then ["x86_64-windows"] else ["i686-windows"];

```suggestion
    platforms = if darwinSupport then [ "x86_64-windows" ] else [ "i686-windows" ];
```
(via nixfmt)
