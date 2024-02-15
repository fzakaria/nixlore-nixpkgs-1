From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:30:21 +0000
Message-ID: <288443.rc1491196559@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490295633@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490295633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491196559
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

I agree that being able to respect `$APP_ENV` and load `.env` if they exist would be a nicer solution. Rather than removing that entire block of code in the patch I'll just swap the `log.Fatal(err)` lines with `log.Println(err)` in the case where `APP_ENV == "production"`. This way, broadcast box will only exit due to no `.env` file when `APP_ENV` has not been defined. This should help inform users (running the package outside of the NixOS module) that environment variables need to be set whilst still allowing the program to run in a service without a `.env` file.

Only downside is that the service in the NixOS module will log a harmless `".env.production file does not exist"` error on start-up. I could fix this by patching a special case for `$APP_ENV == "nixos"` but I'm not sure it's worth it?
