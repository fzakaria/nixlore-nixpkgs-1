From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 19:43:53 +0000
Message-ID: <399266.c2932206298@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2932206298
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

radarr/sonarr won't make the user or group unless it's the default value:

https://github.com/NixOS/nixpkgs/blob/e97c731667172a5a03185b0c655c0e6ce2adf3d0/nixos/modules/services/misc/servarr/radarr.nix#L74-L84

https://github.com/NixOS/nixpkgs/blob/e97c731667172a5a03185b0c655c0e6ce2adf3d0/nixos/modules/services/misc/servarr/sonarr.nix#L79-L89

It seems like this is pretty common behavior:

https://github.com/NixOS/nixpkgs/blob/e97c731667172a5a03185b0c655c0e6ce2adf3d0/nixos/modules/services/misc/forgejo.nix#L796-L808
