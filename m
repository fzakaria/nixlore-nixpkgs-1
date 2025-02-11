From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Does not work after enabling
Date: Tue, 11 Feb 2025 08:25:28 +0000
Message-ID: <380598.c2650105213@nixpkgs.nixlore.dev>
In-Reply-To: <380598@nixpkgs.nixlore.dev>
References: <380598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380598#issuecomment-2650105213
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I've been using the module successfully for a long time:
```
{ ... }:
let
  ntfy_port = 9777;
  ntfy_domain = "ntfy.example.com";
in
{
  environment.persistence."/persist" = {
    directories = [
      "/var/lib/private/ntfy-sh"
    ];
  };
  services = {
    ntfy-sh = {
      enable = true;
      settings = {
        attachment-cache-dir = "/var/lib/private/ntfy-sh/attachments";
        auth-default-access = "deny-all";
        auth-file = "/var/lib/private/ntfy-sh/user.db";
        base-url = "https://${ntfy_domain}";
        cache-file = "/var/lib/private/ntfy-sh/cache-file.db";
        listen-http = "127.0.0.1:${toString ntfy_port}";
      };
    };
    nginx = {
      virtualHosts.${ntfy_domain} = {
        forceSSL = true;
        enableACME = true;
        locations."/" = {
          proxyPass = "http://127.0.0.1:${toString ntfy_port}";
          extraConfig = ''
            proxy_set_header Host ${ntfy_domain};
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection "upgrade";
          '';
        };
      };
    };
  };
}
```
