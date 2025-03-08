From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nextcloud version in example
Date: Sat, 08 Mar 2025 08:31:23 +0000
Message-ID: <387933.rc1986029604@nixpkgs.nixlore.dev>
In-Reply-To: <387933.rc1985256689@nixpkgs.nixlore.dev>
References: <387933@nixpkgs.nixlore.dev> <387933.rc1985256689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387933#discussion_r1986029604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -309,7 +309,7 @@ in {
>        '';
>        example = literalExpression ''
>          {
> -          inherit (pkgs.nextcloud25Packages.apps) mail calendar contact;
> +          inherit (pkgs.nextcloud31Packages.apps) mail calendar contact;

Uhm did something change around that on unstable that I'm missing?

I do have

```nix
    extraApps = with config.services.nextcloud.package.packages.apps; {
      inherit
        bookmarks
        calendar
        contacts
        cospend
        #maps
        notes
        phonetrack
        previewgenerator
        user_oidc
        ;
    };
```

in my config.

Everything in `passthru` should be available as attri from the drv itself fwiw.

That being said, I strongly prefer that suggestion as well given that we shouldn't have to update yet another thing per update.
