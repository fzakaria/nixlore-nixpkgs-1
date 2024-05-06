From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Mon, 06 May 2024 08:17:52 +0000
Message-ID: <309099.c2095429677@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2095429677
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is to just package killall so that people have it available. I don't think this should be run automatically if k3s is stopped, as k3s intentionally [keeps containers running when the K3s service is stopped](https://docs.k3s.io/upgrades/killall). However, you could hook it yourself in your config.

```nix
systemd.services = {
  k3s.onSuccess = [ "killall-k3s.service" ];
  killall-k3s.serviceConfig = {
    Type = "oneshot";
    ExecStart = "${config.services.k3s.package}/bin/k3s-killall.sh";
  };
};
``` 

Adding only a `ExecStop` or `ExecStopPost` hook to the k3s service won't work as killall also stops the k3s service. In fact, it stops every service file in `/etc/systemd/system/` that starts with `k3s` so take care that the killall service doesn't start with k3s.
