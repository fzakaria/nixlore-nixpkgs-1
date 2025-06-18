From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gramps-web: init at 25.6.0; python3Packages.gramps-web-api: init at 3.2.0
Date: Wed, 18 Jun 2025 11:43:40 +0000
Message-ID: <417806.c2983859129@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806#issuecomment-2983859129
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(If you don't want to wait for the `gramps-web-api` tests to run, just add `doCheck = false` to the derivation)

To test it, I have created this `shell.nix`
```
let
  pkgs = import ../nixpkgs { };

  # change this to whatever path you want your files to be placed
  BASE = "/home/toma/projects/gramps-env/base";

  shellFunc =
    {
      mkShell,
      python3Packages,
      wrapGAppsHook3,
      gexiv2,
      osm-gps-map,
      glib-networking,
      gramps-web,
    }:
    mkShell {
      packages = [
        python3Packages.gunicorn
        python3Packages.gramps-web-api

        # Somehow, this wrapping should be done on the python package itself and not the binary that calls the python package
        # so that we don't have to re-specify these
        wrapGAppsHook3
        gexiv2
        osm-gps-map
        glib-networking
      ];
      env = {
        LANGUAGE = "en";
        GRAMPSWEB_USER_DB_URI = "sqlite:///${BASE}/users.sqlite";
        GRAMPSWEB_MEDIA_BASE_DIR = "${BASE}/media";
        GRAMPSWEB_SEARCH_INDEX_DB_URI = "sqlite:///${BASE}/indexdir/search_index.db";
        GRAMPSWEB_STATIC_PATH = "${gramps-web}/share/gramps-web/static";
        GRAMPSWEB_THUMBNAIL_CACHE_CONFIG__CACHE_DIR = "${BASE}/thumbnail_cache";
        GRAMPSWEB_REPORT_DIR = "${BASE}/reports_cache";
        GRAMPSWEB_EXPORT_DIR = "${BASE}/export_cache";
        GRAMPSHOME = "${BASE}";
        GRAMPS_DATABASE_PATH = "${BASE}/grampsdb";
        GRAMPS_FLASK_INSTANCE_PATH = "${BASE}/instance"; # ???? maybe not needed
        GRAMPSWEB_TREE = "Gramps Web"; # Name of the family tree
        GRAMPSWEB_SECRET_KEY = "QAVoeYDzkQves9iDZ5PkxfdUoVElVMVYPqz-QXha6yE"; # Don't use in production
        GRAMPSWEB_LOG_LEVEL = "DEBUG";
      };
    };
in
pkgs.callPackage shellFunc { }
```

Then, all you have to do is run `gunicorn gramps_webapi.wsgi:app` to start the webapp
