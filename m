From: "williameliasson-dev" <williameliasson-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Fri, 06 Dec 2024 20:04:14 +0000
Message-ID: <317544.c2524063734@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2524063734
X-GitHub-Login: williameliasson-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me.  
  
  ```nix
systemd.services.lactd = {
    description = "AMDGPU Control Daemon";
    wantedBy = [ "multi-user.target" ];
    after = [ "multi-user.target" ];
    
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
      Type = "simple";
      # Run as root since we need direct hardware access
      User = "root";
      Group = "root";
      Restart = "on-failure";
      RestartSec = "5";
    };
  };
```
