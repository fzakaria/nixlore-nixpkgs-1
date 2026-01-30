From: "mtroberts" <mtroberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filebrowser-quantum: init module
Date: Fri, 30 Jan 2026 08:20:23 +0000
Message-ID: <420300.c3822461052@nixpkgs.nixlore.dev>
In-Reply-To: <420300@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300#issuecomment-3822461052
X-GitHub-Login: mtroberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Damnjelly found an issue with this module.

```
  config = lib.mkIf cfg.enable {
    users.users.${cfg.user} = {
      description = "Filebrowser-quantum service user";
      isSystemUser = true;
      group = cfg.group;
      home = cfg.home;
      createHome = true;
    };

    users.groups.${cfg.group} = { };
```

This logic should only apply if the user or group respectively is filebrowser-quantum. For example from the filebrowser module:

```
    users.users = lib.mkIf (cfg.user == "filebrowser") {
      filebrowser = {
        inherit (cfg) group;
        isSystemUser = true;
      };
    };

    users.groups = lib.mkIf (cfg.group == "filebrowser") {
      filebrowser = { };
    };
```
