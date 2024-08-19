From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Mon, 19 Aug 2024 22:23:23 +0000
Message-ID: <335653.c2297582654@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#issuecomment-2297582654
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah and maybe something like
```nix
      settings = lib.mkOption {
        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };
        default = { };
        example = {
          LUBELOGGER_ALLOWED_FILE_EXTENSIONS = "";
          LUBELOGGER_LOGO_URL = "";
        };
        description = ''
          Additional configuration for LubeLogger, see
          <https://docs.lubelogger.com/Environment%20Variables>
          for supported values.
        '';
      };
```
and
```nix
      environment = {
        DOTNET_CONTENTROOT = "/var/lib/${cfg.dataDir}";
      } // cfg.settings;
```
to manage configuration.
