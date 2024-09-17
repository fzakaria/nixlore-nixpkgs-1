From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 12:42:57 +0000
Message-ID: <342481.c2355647347@nixpkgs.nixlore.dev>
In-Reply-To: <342481@nixpkgs.nixlore.dev>
References: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481#issuecomment-2355647347
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get a bit further than "Missing configuration" by logging in with `+login anonymous`, but then you get "Invalid application configuration" when trying to run the server.

It seems like this is because the dedicated server doesn't have any launch options in its configuration and I'm not sure if there's anything that can be done to set them via `steamcmd` (there's `app_set_config` but I can't seem to get that to set the launch executable).

Compare: https://steamdb.info/app/440/config/ with https://steamdb.info/app/232250/config/ (you can also see these using `app_info_print <appid>`).
