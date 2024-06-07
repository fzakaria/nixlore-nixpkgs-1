From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Fri, 07 Jun 2024 16:52:53 +0000
Message-ID: <317544.c2155196845@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2155196845
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Edit: Tiny note, but I think the systemd service packaged with LACT is `lactd.service`, so that last line should be `systemd.services.lactd.enable = true` - Otherwise, yep, works fine.

Oh! thanks. I didn't noticed that. I had an issue that some apps created malformed service files. (in this case lact.service) now I know why xD

it seems like the enable is `true` by default. [systemd.services.\<name\>.enable](https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.enable)
so this should be enough as well:
```
  environment.systemPackages = with pkgs; [                                                                                                                                            
    lact                                                                                                                                                                                                                                                                     
  ];                                                                                                                                                                                                                                                                                                                                           
  systemd.packages = with pkgs; [ lact ];
```
