From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 07 Aug 2024 01:06:52 +0000
Message-ID: <317544.c2272429510@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2272429510
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be wrapped up in a `programs.lact.enable` so future users don't have to dig around?
> 

That's a good idea 👍

> I also had to use the bit of config on the wiki.
> 
> ```
>   systemd.services.lactd = {
>     description = "AMDGPU Control Daemon";
>     enable = true;  
>     serviceConfig = {
>       ExecStart = "${pkgs.lact}/bin/lact daemon";
>     };
>     wantedBy = ["multi-user.target"];
>   };
> ```
> 

I don't know why it's necessary to create this service while the service file already exists in the build. The wiki changelog doesn't explain it either.

> Neither `systemd.packages = with pkgs; [ lact ];` nor
> 
> ```
>   systemd.packages = with pkgs; [ lact ];                                                                                                                                                    
>   systemd.services.lactd.enable = true; 
> ```
> 
> worked.

What exactly didn't work?

In my config I have these two lines: There are both `lact` without d. 
```
  environment.systemPackages = with pkgs; [    lact  ];
  systemd.packages = with pkgs; [ lact ];
```
