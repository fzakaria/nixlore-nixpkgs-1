From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 17 Jul 2025 18:49:50 +0000
Message-ID: <347353.rc2214055214@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2213689968@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2213689968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2214055214
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,291 @@
> [...]
> +      # it should look like a path.
> +      check = it: lib.isString it && lib.types.path.check it;
> +    }
> +  );
> +
> +  startupScript =
> +    arg:
> +    if cfg.secretFiles == { } then

oh god, that is a silly typo. I fixed that now. Thanks for finding these issues.
