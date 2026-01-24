From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 24 Jan 2026 13:12:21 +0000
Message-ID: <391574.rc2724138655@nixpkgs.nixlore.dev>
In-Reply-To: <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.patch.0b68ffcf72d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2724138655
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -80,35 +78,60 @@ in
> [...]
> -        default = null;
> -        description = ''
> -          Username of the account that will be automatically logged in at the console.
> -          If unspecified, a login prompt is shown as usual.
> -        '';
> -      };
>      };
>    };

Adding something like this will help users adapt their config
```nix
imports = [
  (lib.mkRemovedOptionModule [ "services" "kmscon" "autologinUser" ] ''
      <Reason for removal / what to use instead>
    '')
];
```
