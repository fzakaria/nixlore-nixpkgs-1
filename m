From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Tue, 11 Mar 2025 18:35:08 +0000
Message-ID: <385295.rc1989922227@nixpkgs.nixlore.dev>
In-Reply-To: <385295.patch.2a574e25f14a@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev> <385295.patch.2a574e25f14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#discussion_r1989922227
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -96,6 +96,10 @@ in
>              mode = "700";
>              inherit (cfg) user group;
>            };
> +          "${cfg.settings.MusicFolder or (WorkingDirectory + "/music")}"."d" = {
> +            mode = "700";
> +            inherit (cfg) user group;

I don't think we should modify the mode or ownership if the music directory already exists.
```suggestion
            mode = ":700";
            user = ":${cfg.user}";
            group = ":${cfg.group}";
```
