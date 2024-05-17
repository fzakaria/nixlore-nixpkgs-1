From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: fix use of listToAttrs
Date: Fri, 17 May 2024 12:49:35 +0000
Message-ID: <312144.rc1604950254@nixpkgs.nixlore.dev>
In-Reply-To: <312144.rc1603938770@nixpkgs.nixlore.dev>
References: <312144@nixpkgs.nixlore.dev> <312144.rc1603938770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312144#discussion_r1604950254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -287,7 +287,7 @@ in
>          (_: value: { Value = value; Status = cfg.preferencesStatus; })
>          cfg.preferences);
>        ExtensionSettings = builtins.listToAttrs (builtins.map
> -        (lang: builtins.nameValuePair
> +        (lang: lib.attrsets.nameValuePair

You don't need to, i just wanted to leave that here a note for next time. 

The organisation inside of lib is mostly internal and usage of it don't need to account for it.

I think expanding the test cases to cover more functionality we have is always with while.
