From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:10:09 +0000
Message-ID: <405607.rc2098364893@nixpkgs.nixlore.dev>
In-Reply-To: <405607.patch.b6f51cf13d46@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.patch.b6f51cf13d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098364893
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -381,6 +381,7 @@ in
>            APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
>            APP_LOG_DIR = "${cfg.dataDir}/var/log";
>          };
> +        phpPackage = lib.mkDefault cfg.package.passthru.php;

```suggestion
        phpPackage = lib.mkDefault cfg.package.passthru.php;
```
Looks better right?
But is still fishy to me. =/
Likely `phpPackage` should be overriden in the davis package. (Ie. This option should not exist.)
I asked you, because you have better context. If it PHP version would never go out of sync from davis package, I think, davis package is the place to override the php version. So my previous suggestion was a bad one. Which I corrected in sequence. But given thought to this. I'm not invalidating what you are doing here. Just seeing if this really makes sense. I have no application context. :-)

If php is allowed to be of different versions, it would duplicate the version of php used. So I expect this php option to be the wrong place for this.
