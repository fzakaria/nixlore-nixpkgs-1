From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Tue, 20 Feb 2024 17:51:48 +0000
Message-ID: <288443.rc1496255873@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490295633@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490295633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1496255873
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/broadcast-box/ignore-env-file.patch b/pkgs/by-name/br/broadcast-box/ignore-env-file.patch
> @@ -0,0 +1,32 @@
> [...]
> +-		}
> +-	} else {
> +-		log.Println("Loading `" + envFileDev + "`")
> +-
> +-		if err := godotenv.Load(envFileDev); err != nil {
> +-			log.Fatal(err)
> +-		}
> +-	}

Broadcast box have now made `.env.production` the default instead of `.env.development` when `$APP_ENV` is undefined. To keep things simple I will just add a special case for `$APP_ENV == "nixos"` that doesn't attempt to load any `.env` files. 

Running broadcast box standalone without `$APP_ENV` set to `nixos` will require a `.env.production` file in the cwd. Otherwise, broadcast box quits with a `".env.production: no such file"` error. This matches upstream documentation so I think it's acceptable behaviour.
