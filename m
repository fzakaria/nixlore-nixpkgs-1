From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: add html files
Date: Sat, 20 Jan 2024 08:48:38 +0000
Message-ID: <281844.c1901976157@nixpkgs.nixlore.dev>
In-Reply-To: <281844@nixpkgs.nixlore.dev>
References: <281844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281844#issuecomment-1901976157
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example nginx configuration with enable monitoring its work:
```
  services.nginx = {
    package = pkgs.angieQuic;
    recommendedGzipSettings = true;
    recommendedBrotliSettings = true;
    upstreams = {
      "syncthing" = {
        servers = { "0.0.0.0:8384" = { fail_timeout = "0"; }; };
        extraConfig = ''
          zone syncthing 256k;
        '';
      };
    };
    virtualHosts."console.example.com" = {
      locations."/" = {
        alias = "${pkgs.angie-console-light}/share/angie-console-light/html/";
      };
      locations."/api/" = {
        extraConfig = ''
          api /status/;
          api_config_files on;
          access_log off;
        '';
      };
    };
    virtualHosts."syncthing.example.com" = {
      root = "${pkgs.syncthing.data}/share/syncthing/html";
      extraConfig = ''
        status_zone syncthing;
      '';
      locations."/" = {
        tryFiles = "$uri @syncthing";
        priority = 1100;
        extraConfig = ''
          status_zone 'syncthing static';
          add_header Cache-Control 'public, max-age=2419200, must-revalidate';
        '';
      };
      locations."@syncthing" = {
        proxyPass = "http://syncthing";
        priority = 4100;
        extraConfig = ''
          status_zone 'syncthing dynamic';
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;
          proxy_read_timeout 600s;
          proxy_send_timeout 600s;
        '';
      };
    };
  };
```
