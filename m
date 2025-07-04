From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: new module issues with mandatory DB_PASSWORD_FILE option
Date: Fri, 04 Jul 2025 11:22:43 +0000
Message-ID: <422234.c3035710896@nixpkgs.nixlore.dev>
In-Reply-To: <422234@nixpkgs.nixlore.dev>
References: <422234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422234#issuecomment-3035710896
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone stumbling upon this issue in future, just note that below config works for deploying bookstack with new module. You can also see the [nixos-tests](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/tests/bookstack.nix) to get a valid config.

Just make sure that `app_key` is not some random string but generated using `openssl rand -base64 32` and should be in the format `base64:<key>`, like `base64:QPFB+C9Evs4XW0Bm9Dmti8Hy57NYNBhWBa8q1ENGc8w=`.

otherwise it will throw
-  `production.ERROR: Unsupported cipher or incorrect key length. Supported ciphers are: aes-128-cbc, aes-256-cbc, aes-128-gcm, aes-256-gcm.`
-  `production.ERROR: Uncaught ErrorException: Cannot modify header information - headers already sent by (output started at ...`

here `fqdn = bookstack.example.com` in my case.
```nix
      services.bookstack = {
        enable = true;
        settings = {
          # use `openssl rand -base64 32`
          APP_KEY_FILE = pkgs.writeText "appSecret" "base64:QPFB+C9Evs4XW0Bm9Dmti8Hy57NYNBhWBa8q1ENGc8w=";

          APP_URL = "https://${fqdn}";
          DB_HOST = "localhost";
          DB_PORT = 3306;
          DB_USERNAME = "bookstack";
          DB_DATABASE = "bookstack";
          DB_SOCKET = "/run/mysqld/mysqld.sock";
        };
        nginx = {
          onlySSL = false;
          serverName = fqdn;
        };
      };

      services.mysql = {
        enable = true;
        package = pkgs.mariadb;
        settings.mysqld.character-set-server = "utf8mb4";

        ensureDatabases = [ "bookstack" ];
        ensureUsers = [
          {
            name = "bookstack";
            ensurePermissions = {
              "bookstack.*" = "ALL PRIVILEGES";
            };
          }
        ];
      };
```
