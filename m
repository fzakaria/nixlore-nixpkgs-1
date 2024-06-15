From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Sat, 15 Jun 2024 15:23:39 +0000
Message-ID: <303442.c2169892570@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2169892570
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to run some docker services with this thing and came to the conclusion that UMask needs to be "0022" or something along those lines.
The reason is that if you try to run a docker service that runs via a user other than root that they don't have the permissions to start. The GNS3 init script tries to run another one of the scripts as that user via su. The other script is put there via a bind to a subdir in the GNS3 working directory. If UMask is 0077 as it is currently that other script doesn't have permissions so that the user declared in the docker image can execute it and the docker image entrypoint can never start.
I hope this all makes sense. I added this to the config I posted above if anyone wants to get around this:
```nix
      UMask = pkgs.lib.mkForce "0022";
```
