From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Mon, 12 Feb 2024 17:02:45 +0000
Message-ID: <286399.rc1486500388@nixpkgs.nixlore.dev>
In-Reply-To: <286399.rc1485679152@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.rc1485679152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1486500388
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -142,6 +142,63 @@ rec {
>  
>    };
>  
> +  iniWithGlobalSection = {

I did deduplicate it, however I used an inline inherit statement with an attrset which *works* but isn't the most straightforward syntax, however I didn't want to introduce a global let statement at the top since it makes refactoring harder if the formats ever move to a separate file or such, and it has the potential for name collisions.

If the syntax is fine in your opinion please go ahead and resolve this, otherwise gimme a heads-up and I'll change it to a more conventional top-of-file let statement (or just move it to its own file like the Java properties).

By the way, this also moves the gitIni up into this so we can share the ini atoms.
