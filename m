From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Fri, 17 Nov 2023 00:00:08 +0000
Message-ID: <267555.rc1396514087@nixpkgs.nixlore.dev>
In-Reply-To: <267555.rc1396381209@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.rc1396381209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1396514087
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,61 @@
> [...]
>      seclists
>      wfuzz
>    ]
> +, writeShellScriptBin
> +, tree
>  }:
> +let
> +  version = "unstable-2023-11-14";

> The versioning is a bit weird, since this is a sort of metapackage.

Yes, the only other precedent like this I know is [nixos-firewall-tool](https://search.nixos.org/packages?channel=unstable&show=nixos-firewall-tool&from=0&size=250&sort=relevance&type=packages&query=nixos-firewall-tool) and it just doesn't have a version entry so we could probably just drop the version attribute here as well since symlinkJoin doesn't require it.

Also I wouldn't really count this as version bump since it's not a breaking change, it's also not a new feature, and we also don't fix a bug, it's just changing some background wiring.
