From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sat, 14 Sep 2024 15:02:44 +0000
Message-ID: <338351.rc1759749381@nixpkgs.nixlore.dev>
In-Reply-To: <338351.rc1759685469@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.rc1759685469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1759749381
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    })
> +  ];
> +
> +  migrationScript = writeShellApplication {
> +    name = "winbox-migrate";
> +    text = ''
> +      XDG_DATA_HOME=''${XDG_DATA_HOME:-$HOME/.local/share}
> +      sourceFile="$HOME/.wine/drive_c/users/$USER/Application Data/Mikrotik/Winbox/Addresses.cdb"

> Hmm, does this path actually work for you? In winbox3 we override home

I had written the migration script based on the original forum post and my local (manual!) installation of WinBox 3. I'll adjust this to cover the default path used by our winbox3 package.
