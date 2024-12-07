From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Sat, 07 Dec 2024 20:33:40 +0000
Message-ID: <362825.rc1874560151@nixpkgs.nixlore.dev>
In-Reply-To: <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1874560151
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1307,6 +1307,7 @@ mapAliases {
>    unifi8 = unifi; # Added 2024-11-15
>    unifiLTS = throw "'unifiLTS' has been removed since UniFi no longer has LTS and stable releases. Use `pkgs.unifi` instead."; # Added 2024-04-11
>    unifiStable = throw "'unifiStable' has been removed since UniFi no longer has LTS and stable releases. Use `pkgs.unifi` instead."; # Converted to throw 2024-04-11
> +  unl0kr = lib.warnOnInstantiate "'unl0kr' is now deprecated, as it's now included in buffybox." buffybox; # Deprecated since 2024-12-07

```suggestion
```
And wrap the entire derivation in [`unl0kr/package.nix`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/un/unl0kr/package.nix) under `lib.warn`, similar to [this](https://github.com/NixOS/nixpkgs/blob/2f7f4f9432a94d75709db956dd19f6a91f7166a9/pkgs/by-name/pa/pay-respects/package.nix#L13).
