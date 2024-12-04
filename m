From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Wed, 04 Dec 2024 14:47:24 +0000
Message-ID: <361759.c2517648736@nixpkgs.nixlore.dev>
In-Reply-To: <361759@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#issuecomment-2517648736
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# How to work : 

```
# Enable GLPI Agent
  services.glpiAgent = {
    enable = true;    
    servers = [ "https://server.com" ];
    extraConfig = ''
      delaytime = 3600
      lazy = 0
      scan-homedirs = 0
      scan-profiles = 0
      html = 0
      backend-collect-timeout = 30
      force = 1
      no-p2p = 0
      user = USER
      password = PASSWORD
      timeout = 180
      no-httpd = 0
      logger = stderr
      logfacility = LOG_USER
      color = 0
      debug = 0
    '';
  };
```
