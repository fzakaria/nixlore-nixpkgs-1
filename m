From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: changing `stateDir` makes service unable to start
Date: Thu, 27 Feb 2025 18:19:31 +0000
Message-ID: <385595.c2688749983@nixpkgs.nixlore.dev>
In-Reply-To: <385595@nixpkgs.nixlore.dev>
References: <385595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385595#issuecomment-2688749983
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely:
```
    services.forgejo = {
      enable = true;
      # Forgejo is a dropin replacement
      package = pkgs.forgejo;
      #package = pkgs.gitea;
      #package = pkgs.unstable.forgejo;
      stateDir = "/media2/forgejo/repos/";
      settings = {
        server = {
          ROOT_URL = "https://gitea.krutonium.ca/";
          HTTP_PORT = 3001;
          DOMAIN = "gitea.krutonium.ca";
        };
        "attachment" = {
          MAX_SIZE = 1000;
        };
        "git.timeout" = {
          DEFAULT = 720;
          MIGRATE = 30000;
          MIRROR = 72000;
          CLONE = 30000;
          PULL = 30000;
          GC = 60;
        };
        service = {
          DISABLE_REGISTRATION = true;
          #COOKIE_SECURE = true;
        };
        indexer = {
          REPO_INDEXER_ENABLED = true;
        };
        DEFAULT = {
          APP_NAME = "Krutonium's Forgejo Service";
        };
      };
      database = {
        type = "sqlite3";
        user = "gitea";
        name = "gitea";
      };
    };

```
