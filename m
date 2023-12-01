From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Fri, 01 Dec 2023 17:06:03 +0000
Message-ID: <271442.c1836473059@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-1836473059
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both very much for your helpful replies.

I am new to NixOS, so please excuse my ignorance about these matters.
I actually want to run squeezelite as a user service, since this is for my personal machine - I hadn't realised that Pulseaudio had to be run systemd-wide if one used the NixOS system module.

I thus added this to my home-manager configuration instead, and it all works fine:
```
  systemd.user.startServices = true;
  systemd.user.services.squeezelite =
    let name = "myplayer";
        server = "myserver";
    in {
      Unit.Description = "squeezelite player";
      Unit.After = [ "network-online.target" "sound.target" ];
      Install.WantedBy = [ "default.target" ];
      Service = {
        ExecStart = "${pkgs.squeezelite-pulse}/bin/squeezelite-pulse -n ${name} -s ${server} -d all=info";
      };
    };

```

Thanks again, and sorry for the noise!
