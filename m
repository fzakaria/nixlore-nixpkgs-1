From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 02:30:59 +0000
Message-ID: <288443.rc1490295633@nixpkgs.nixlore.dev>
In-Reply-To: <288443.r1881616405@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.r1881616405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1490295633
X-GitHub-Login: fpletz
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

I agree with removing the error message since they would be very misleading in the NixOS module. I'm not sure if we should remove support for loading `.env` files completely without any notice though. People can still run the service binary without the NixOS module and might be opting to use it with an `.env` file as it is documented upstream.

Maybe we should still load the production env file if `$APP_ENV` is set to `production`? And additionally don't try to load any `.env` file at all if `$APP_ENV` is set to an empty string or `nixos` and set this in the NixOS module?
