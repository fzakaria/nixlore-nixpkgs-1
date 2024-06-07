From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Fri, 07 Jun 2024 06:14:32 +0000
Message-ID: <317544.c2154154336@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2154154336
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is adding a new service module necessary? I checked the PR. as it doesn't have any new options, I think just installing the unit from the `lact` module accomplishes the same thing. 

I have this on my `configurations.nix` file:

```
  environment.systemPackages = with pkgs; [                                                                                                                                            
    lact                                                                                                                                                                                                                                                                     
  ];                                                                                                                                                                                                                                                                                                                                           
  systemd.packages = with pkgs; [ lact ];                                                                                                                                                    
  systemd.services.lact.enable = true; 
```
afterward you should have `systemctl status lactd.service`
