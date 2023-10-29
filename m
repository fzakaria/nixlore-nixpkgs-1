From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:18:59 +0000
Message-ID: <264087.rc1375408586@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375408586
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +    systemd.services.matter-server = {
> +      after = [
> +        "network-online.target"
> +        "avahi-daemon.target"
> +      ];
> +      wantedBy = [
> +        "multi-user.target"
> +        "home-assistant.target"

```suggestion
        "home-assistant.target"
```

Preferably via `wants` and `before`, because if `home-assistant.target` isn't reached, you'll still want `mattter-server.service` to boot up.
