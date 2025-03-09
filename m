From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Sun, 09 Mar 2025 12:25:25 +0000
Message-ID: <388414.c2708831260@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-2708831260
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If PAPERLESS_DBHOST is defined in [services.paperless.environmentFile](https://search.nixos.org/options?channel=unstable&show=services.paperless.environmentFile&from=0&size=50&sort=relevance&type=packages&query=services.paperless), this could cause a problem. It seems a bit silly to me because, I think obfuscating it from the github repo by doing something along the line of ```services.paperless.settings.PAPERLESS_DBHOST = builtins.readFile config.sops.secrets."MySecret".path``` should be enough for an IP (maybe it's just me, but I don't care about exposing a public IP in the nix store). So I'm waiting for feedback to know how to evolve this changes. Rn I'm thinking about something like ```PrivateNetwork = cfg.database.createLocally or ((cfg.settings ? PAPERLESS_DBHOST == false) && (cfg.environmentFile == null))```. This way it would not cause problem with setting PAPERLESS_DBHOST to a non-local database in cfg.environmentFile, but if you use environmentFile for something else, it will set PrivateNetwork to false even if you are using SQLite.
To be fair cfg.environmentFile could also conflict with ```cfg.database.createLocally = true;``` if it sets PAPERLESS_DBHOST in the environmentFile (which would be even more silly).
