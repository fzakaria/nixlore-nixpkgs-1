From: "kiesenverseist" <kiesenverseist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 30 Aug 2025 10:32:56 +0000
Message-ID: <332296.c3239177527@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3239177527
X-GitHub-Login: kiesenverseist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been using this on my server with an `slzb-mr` radio, and It's been working great. Since that's a network radio I did have to [reference the home assistant addon](https://github.com/home-assistant/addons/blob/master/openthread_border_router/rootfs/etc/s6-overlay/s6-rc.d/socat-otbr-tcp/run) to see how they handled it. OTBR doesn't seem to be able to directly connect to network URLs. 

I made this small systemd service in my config:
```nix
  systemd.services.otbr-network = {
    description = "otbr network to tty";
    requires = [ "network-online.target" ];
    after = [ "network-online.target" ];
    wantedBy = [ "otbr-agent.service" ];
    before = [ "otbr-agent.service" ];
    path = [pkgs.socat];
    script = ''
      socat -d pty,raw,echo=0,link=/tmp/ttyOTBR,ignoreeof "tcp:192.168.1.35:6638"
    '';
  };
```

I then set my radio URL to `spinel+hdlc+uart:///tmp/ttyOTBR?uart-baudrate=460800`. It'd be nice if this module could handle this usecase too. Maybe a network option under the radio attrset that sets up this service? Then we'd be at feature parity with the home assistant addon. If it's out of scope for this PR, I'd be happy to give it a try myself after this gets merged.
