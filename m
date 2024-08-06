From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Tue, 06 Aug 2024 23:20:21 +0000
Message-ID: <317544.c2272322425@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2272322425
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be wrapped up in a `programs.lact.enable` so future users don't have to dig around?

I also had to use the bit of config on the wiki.
```
  systemd.services.lactd = {
    description = "AMDGPU Control Daemon";
    enable = true;  
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    wantedBy = ["multi-user.target"];
  };
```

Neither
 ```systemd.packages = with pkgs; [ lact ];```
nor 
```
  systemd.packages = with pkgs; [ lact ];                                                                                                                                                    
  systemd.services.lactd.enable = true; 
  ```
  worked.
