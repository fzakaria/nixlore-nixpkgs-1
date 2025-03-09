From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Sun, 09 Mar 2025 12:34:16 +0000
Message-ID: <388414.c2708834785@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-2708834785
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the best would be to add an option like this (rough draft) :
```nix
database = {
  createLocally = lib.mkOption {
    type = lib.types.bool;
    default = false;
    description = ''
      Configure local PostgreSQL database server for Paperless.
    '';
  };
  isLocal = lib.mkOption {
    type = lib.types.bool;
    default = cfg.database.createLocally or ((cfg.settings ? PAPERLESS_DBHOST == false) && (cfg.environmentFile == null));
    description = ''
      Whether the database used by paperless is local. Need to be set manually to true to restrict network if database is local and cfg.database.createLocally is not used, or PAPERLESS_DBHOST is set to a path, or environmentFile is used (because it could set PAPERLSESS_DBHOST to an unknown value).
    '';
  };
};
```

Side note : this options could also use ```lib.hasPrefix "/"``` as mentioned at the end of the commit message.
