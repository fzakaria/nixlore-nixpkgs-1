From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Tue, 14 Apr 2026 06:33:18 +0000
Message-ID: <421980.c4241724948@nixpkgs.nixlore.dev>
In-Reply-To: <421980@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#issuecomment-4241724948
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you supposed to use/test this exactly?

Exactly the same way as the element-web package. You need to setup a static files web server that points the web root to this package.

For example using NGINX:
```nix
{
  services.nginx.enable = true;
  services.nginx.virtualHosts."localhost" = {
    listen = [{
      addr = "[::1]";
      port = yourPort;
    }];
    root = pkgs.excalidraw-app;
  };
}
```
