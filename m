From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 14 Aug 2024 17:23:08 +0000
Message-ID: <317544.c2289395725@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2289395725
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works!
Although, since `enable` is true by default, you can get away with the oneliner of `systemd.services.lactd.wantedBy = ["multi-user.target"];`

This brings the total to make LACT work a three-liner:
```
  environment.systemPackages = with pkgs; [ lact ];
  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = ["multi-user.target"];
```

Also in case anyone stumbles on this in the future (and perhaps it should even be included in `programs.lact.enable`?), `boot.kernelParams = [ "amdgpu.ppfeaturemask=0xfffd7fff" ];` is needed to unlock voltage and clock control. Alternatively `0xffffffff` can be used, although that featuremask is occasionally reported to cause flickering.
