From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 18 Mar 2025 13:16:55 +0000
Message-ID: <365057.rc2001027248@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2001027248
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -430,6 +459,7 @@ let
>           else throw message)
>         true
>         (final.parsed.abi.assertions or []);
> +    assert (lib.listToAttrs (lib.map (key: lib.nameValuePair key final.${key}) (lib.attrNames toolchain))) == toolchain;

Not blocking:

If `(lib.listToAttrs (lib.map (key: lib.nameValuePair key final.${key}) (lib.attrNames toolchain)))` were extracted to a `let` binding, we could write a good assertion message here.
