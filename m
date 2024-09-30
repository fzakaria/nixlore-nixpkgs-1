From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Mon, 30 Sep 2024 18:17:21 +0000
Message-ID: <345505.c2383870948@nixpkgs.nixlore.dev>
In-Reply-To: <345505@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#issuecomment-2383870948
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI we are running speedtest-go with nginx and the following virtualhosts config:

```nix
    services.nginx.recommendedProxySettings = true;

    services.nginx.virtualHosts.${config.base.fqdn}.locations = {
      # This mess is needed to support /librespeed instead of /librespeed/
      "~ ^/librespeed/?((?!.*backend).*)$" = {
        alias = "${pkgs.librespeed-frontend}/$1";
      };      "= /librespeed/servers.json" = {
        extraConfig = ''
          add_header Content-type application/json;
        '';
        return = let
          mkServers = map (s: s // { dlURL = "garbage.php"; ulURL = "empty.php"; pingURL = "empty.php"; getIpURL = "getIP.php"; })
            config.profiles.speedtest.librespeed.servers;
        in "200 '${builtins.toJSON mkServers}'";
      };
      "/librespeed/backend/" = {
        proxyPass = "http://127.0.0.1:8989/backend/";
        extraConfig = ''
          add_header Cache-Control 'no-store, no-cache, max-age=0, no-transform';
          add_header Last-Modified $date_gmt;
            if_modified_since off;
            expires off;
            etag off;

          access_log off;
          gzip off;
          log_not_found off;
          server_tokens off;
          tcp_nodelay on;
          tcp_nopush on;
          sendfile on;
          client_max_body_size 50M;
          proxy_read_timeout 999;
          proxy_buffers 16 128k;
        '';
      };
    };
