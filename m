From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Mon, 24 Mar 2025 01:48:07 +0000
Message-ID: <388902.rc2009348861@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2009348861
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -313,9 +327,15 @@ in
> [...]
> +    environment.etc = lib.mkMerge [
> +      {
> +        "gdm/custom.conf".source = configFile;
> +      }
>  
> -    environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
> +      (lib.mkIf cfg.gdm.xorg {
> +        environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;

Typo: you have `environment.etc` repeated here:
```suggestion
        "gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
```

---

Incidentally, I think this `mkMerge` is a little unecessary, you could just do:

```nix
environment.etc = {
  "gdm/custom.conf".source = configFile;
  "gdm/Xsession" = lib.mkIf cfg.gdm.xorg {
    source = config.services.displayManager.sessionData.wrapper;
  };
}
```

(I don't think `"gdm/Xsession".source = lib.mkIf` works because that crosses the submodule boundary, but I haven't verified that. If it does work it is neater imo)
