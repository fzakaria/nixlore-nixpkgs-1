From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homebox: services.homebox.settings' is not of type `attribute set of string'
Date: Sat, 15 Mar 2025 06:08:28 +0000
Message-ID: <390015.c2726258841@nixpkgs.nixlore.dev>
In-Reply-To: <390015@nixpkgs.nixlore.dev>
References: <390015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390015#issuecomment-2726258841
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use an attribute set of strings like:

```nix
           services.homebox = {
                enable = true;
                settings = {
                  HBOX_STORAGE_DATA = "/var/lib/homebox/data";
                  HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
                  HBOX_OPTIONS_ALLOW_REGISTRATION = "true";
                  HBOX_MODE = "production";
                };
              };
```
