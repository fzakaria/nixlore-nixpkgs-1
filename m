From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emulationstation: init module
Date: Mon, 10 Feb 2025 19:56:04 +0000
Message-ID: <375123.rc1949793632@nixpkgs.nixlore.dev>
In-Reply-To: <375123.patch.42e52c221ff9@nixpkgs.nixlore.dev>
References: <375123@nixpkgs.nixlore.dev> <375123.patch.42e52c221ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375123#discussion_r1949793632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/emulationstation.nix b/nixos/modules/services/x11/desktop-managers/emulationstation.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.xserver.desktopManager.session = [
> +      {
> +        name = "EmulationStation";
> +        start = ''
> +          ${cfg.package}/bin/emulationstation -f ${escapeShellArgs cfg.extraArgs} &

```suggestion
          ${lib.getExe cfg.package} -f ${escapeShellArgs cfg.extraArgs}
```
