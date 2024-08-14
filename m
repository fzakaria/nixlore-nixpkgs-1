From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 14 Aug 2024 15:18:43 +0000
Message-ID: <317544.c2289094848@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2289094848
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahydronous 
Oh. you're right. 👍
The config that I sent wasn't enough to autostart the service. I personally only start it manually so I never noticed it. 
I think overriding the config file isn't necessary. It's only missing the wantedBy argument.
Could you try this:
```
  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
  };
  ```
