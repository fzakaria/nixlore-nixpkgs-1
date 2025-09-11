From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Thu, 11 Sep 2025 14:39:31 +0000
Message-ID: <290485.rc2341208698@nixpkgs.nixlore.dev>
In-Reply-To: <290485.rc2205451644@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.rc2205451644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r2341208698
X-GitHub-Login: Enzime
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

```suggestion
        assertion = (cfg.settings.gui ? password) -> cfg.guiPasswordFile == null;
```

Also works and is clearer IMO
