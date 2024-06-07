From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Fri, 07 Jun 2024 16:03:35 +0000
Message-ID: <317544.c2155126088@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2155126088
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is adding a new service module necessary? I checked the PR. as it doesn't have any new options, I think just installing the unit from the `lact` module accomplishes the same thing.
> 
> I have this on my `configurations.nix` file:
> 
> ```
>   environment.systemPackages = with pkgs; [                                                                                                                                            
>     lact                                                                                                                                                                                                                                                                     
>   ];                                                                                                                                                                                                                                                                                                                                           
>   systemd.packages = with pkgs; [ lact ];                                                                                                                                                    
>   systemd.services.lact.enable = true; 
> ```
> 
> afterward you should have `systemctl status lactd.service`

Oh. I uh, I've been using NixOS for ages and just assumed these services were not in pkgs at all because it was extremely unclear to me.

Huh.

Well, thank you, that clears up an issue I've had for a long time.

Edit: Tiny note, but I think the systemd service packaged with LACT is `lactd.service`, so that last line should be `systemd.services.lactd.enable = true` - Otherwise, yep, works fine.
