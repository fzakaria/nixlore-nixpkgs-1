From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages.whiteboard: init at 1.0.4; nextcloudPackages: update
Date: Thu, 26 Sep 2024 12:38:55 +0000
Message-ID: <342773.c2376839563@nixpkgs.nixlore.dev>
In-Reply-To: <342773@nixpkgs.nixlore.dev>
References: <342773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342773#issuecomment-2376839563
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Good point, packaged the backend server and added an module for it.

Works for me

``` 
  environment.etc."nextcloud-admin-pass".text = "test123";
  services.nextcloud = {
    enable = true;
    hostName = "localhost";
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps) whiteboard;
    };
    extraAppsEnable = true;
    config.adminpassFile = "/etc/nextcloud-admin-pass";
  };

  services.nextcloud-whiteboard-server = {
    enable = true;
    settings = {
      NEXTCLOUD_URL = "http://localhost";
      JWT_SECRET_KEY = "test123";
    };
  };
```

```
nextcloud-occ config:app:set whiteboard collabBackendUrl --value="http://localhost:3002"
nextcloud-occ config:app:set whiteboard jwt_secret_key --value="test123"
```
