From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 23 Oct 2025 19:59:19 +0000
Message-ID: <413335.c3438894788@nixpkgs.nixlore.dev>
In-Reply-To: <413335@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#issuecomment-3438894788
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait. I updated the files and wrote a basic `devenv.nix` file for testing purposes. Everything seems to be working.

```nix
{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  stateDir = "${config.env.DEVENV_STATE}/umap";
in
{
  packages = [ pkgs.umap ];

  env = {
    UMAP_ALLOW_ANONYMOUS = 1;
    MEDIA_ROOT = "${stateDir}/data";
    STATIC_ROOT = "${stateDir}/static";
  };

  services.postgres = {
    enable = true;
    listen_addresses = "localhost";
    extensions = p: [ p.postgis ];
    initialDatabases = [ { name = "umap"; } ];
    # TODO: Not sure if this is required
    #initialScript = ''
    #  CREATE EXTENSION IF NOT EXISTS postgis;
    #'';
  };
  processes.umap.exec = ''
    export SECRET_KEY=testing
    mkdir -p ${stateDir}
    umap collectstatic --noinput
    umap wait_for_database
    umap migrate
    umap-serve --proxy-headers --uds ${stateDir}/uvicorn.sock --no-access-log
  '';

  services.nginx = {
    enable = true;
    httpConfig = ''
      map $http_upgrade $connection_upgrade {
        default upgrade;
      }
      upstream umap {
        server unix:${stateDir}/uvicorn.sock;
      }
      server {
        listen 8080;
        server_name _;
        location / {
          proxy_set_header Host $http_host;
          proxy_set_header X-Forwarded-For $remote_addr;
          proxy_set_header X-Forwarded-Proto $scheme;
          proxy_set_header Upgrade $http_upgrade;
          proxy_set_header Connection $connection_upgrade;
          proxy_redirect off;
          proxy_buffering off;
          proxy_pass http://umap/;
        }
        location /static {
            autoindex off;
            access_log off;
            log_not_found off;
            sendfile on;
            gzip on;
            gzip_vary on;
            alias ${stateDir}/static/;   
        }

        location /uploads {
            autoindex off;
            sendfile on;
            gzip on;
            gzip_vary on;
            alias ${stateDir}/data/;
            # Exclude direct acces to geojson, as permissions must be
            # checked py django.
            location /uploads/datalayer/ { return 404; }
        }
      }
    '';
  };
}
```
