From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/sshx, nixosTests.sshx}: init
Date: Mon, 04 Dec 2023 18:08:14 +0000
Message-ID: <271948.c1839196995@nixpkgs.nixlore.dev>
In-Reply-To: <271948@nixpkgs.nixlore.dev>
References: <271948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271948#issuecomment-1839196995
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NyCodeGHG Took me some time to figure out the webserver options for the grpc endpoint so I just add an option for that, all you have to do to setup sshx now with a reverse proxy is this:

```nix
services.sshx = {
  enable = true;
  nginx.enable = true; # or caddy.enable
  settings.hostName = "sshx.ilanjoselevich.com";
};
```

Usually people would want to use sshx behind a reverse proxy so I decided to take care of that for them. But it is optional, they can configure (and figure) it (out) themselves if they want. Upstream does not have proper docs as you are aware.
