From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intune-portal: daemon fails to bind to socket
Date: Fri, 25 Apr 2025 19:08:38 +0000
Message-ID: <401783.c2831221490@nixpkgs.nixlore.dev>
In-Reply-To: <401783@nixpkgs.nixlore.dev>
References: <401783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401783#issuecomment-2831221490
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon process expects the `/run/intune` directory to already exist with appropriate permissions when it starts, which is done if you enable the service:

```nix
services.intune.enable = true;
```

If you are doing something unusual and don't want to do that, you could cherry-pick the part of the service configuration which instructs systemd-tmpfiles to create the directory (but you'll be missing the identity broker and appropriate PAM configuration to make intune run correctly):

```nix
systemd.tmpfiles.packages = [ pkgs.intune-portal ];
```
