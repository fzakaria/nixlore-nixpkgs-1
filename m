From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Mon, 14 Jul 2025 17:30:01 +0000
Message-ID: <290485.rc2205451644@nixpkgs.nixlore.dev>
In-Reply-To: <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r2205451644
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -837,6 +852,12 @@ in
>            from the configuration, creating path conflicts.
>          '';
>        }
> +      {
> +        assertion = (cfg.settings.gui.password or false) -> cfg.guiPasswordFile == null;

Unfortunately that assertion also doesn't work correctly. You'll need to use this one instead:
```suggestion
        assertion = !((hasAttr "password" cfg.settings.gui) && (cfg.guiPasswordFile != null));
```
