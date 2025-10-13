From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Mon, 13 Oct 2025 10:14:20 +0000
Message-ID: <418378.rc2425816193@nixpkgs.nixlore.dev>
In-Reply-To: <418378.rc2424764295@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.rc2424764295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2425816193
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1125,6 +1125,26 @@ in
> [...]
> +              lib.versionAtLeast overridePackage.version "32.0.0"
> +              || (cfg.config.adminuser != null && cfg.config.adminpassFile != null);
> +            message = ''
> +              Disabling initial admin user creation is only available on Nextcloud >= 32.0.0.
> +            '';
> +          }
> +          {
> +            assertion = cfg.config.adminuser != null || cfg.config.adminpassFile == null;

> We already had this discussion above and my argument was that the error messages are a bit nicer, but I can also change it if you want.

I think there's a misunderstanding: the condition you write is equivalent to `adminuser == null -> adminpassFile == null`. 

So you can keep those two conditions (I agree with the rationale from last time), I just think after re-visiting that this is the better way to write it down.

> Why do you want to get rid of adminpassFile?

My point is, nextcloud31 won't live forever, so at some point we don't need the adminpassFile thing anymore.
I think that's a bad option in its current shape since it won't change anything after the very first install which makes it kinda useless.

So, I'd prefer to have it default to null or entirely gone at some point, but that's obviously nothing for this PR.

I was mainly asking because I didn't remember us discussing this.
