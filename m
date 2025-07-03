From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geph5: GUI login fails with "missing field 'obfs_key'" error
Date: Thu, 03 Jul 2025 09:27:59 +0000
Message-ID: <419271.c3031556782@nixpkgs.nixlore.dev>
In-Reply-To: <419271@nixpkgs.nixlore.dev>
References: <419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419271#issuecomment-3031556782
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
 systemd.services.geph = {
      description = "geph";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        TimeoutStartSec = 0;
        Type = "simple";
        ExecStart = "${pkgs.geph}/bin/geph5-client --config ${config.sops.secrets.geph5-config.path}";
        Restart = "on-failure";
        RestartSec = "5s";
      };
    };
```

I wrote a simple systemd service to enable the command-line version of geph to start on boot, and then used [dae](https://github.com/daeuniverse/dae) to implement traffic splitting.
You can refer to the following content when writing your configuration file.
https://github.com/geph-official/geph5/tree/master/binaries/geph5-client
https://hackmd.io/@RVd35hG7TziAIk-XA24QLA/r1XjIdbWA
