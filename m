From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Fri, 06 Jun 2025 18:37:56 +0000
Message-ID: <385295.c2950146256@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2950146256
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just as a note for others, this does in fact break existing setups if you are using a MusicFolder that isn't /var/lib.. need to add it to your serviceConfig ReadOnlyPaths now.
> 
> ```
> systemd.services.navidrome.serviceConfig.ReadOnlyPaths = [
>       config.services.navidrome.settings.MusicFolder
> ];
> ```

Oh very interesting! I'm not doing that [on my instance](https://frodux.dev/Frodux/nixos/src/branch/main/modules/navidrome.nix) (25.05). Has additional hardening maybe been added to `master`'s copy of the service?
