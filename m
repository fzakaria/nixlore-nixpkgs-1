From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sat, 14 Sep 2024 07:18:01 +0000
Message-ID: <338351.rc1759686105@nixpkgs.nixlore.dev>
In-Reply-To: <338351.rc1759685469@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.rc1759685469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1759686105
X-GitHub-Login: sochotnicky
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

And - no clue why the difference between AppData vs Application Data subpaths. Might have to do with version of Windows that was originally "faked", but I have no `Application Data` directory in there (which is meant to be an alias for `AppData/Roaming` on new Windows versions as I understand it.
