From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Fri, 16 Feb 2024 22:21:13 +0000
Message-ID: <288443.rc1493035018@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490295633@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490295633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1493035018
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

On second thought that error message was bothering me so I've modified the patch to check for `$APP_ENV == "nixos"`. Let me know if you'd rather avoid the extra patching.
