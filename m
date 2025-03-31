From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Homarr
Date: Mon, 31 Mar 2025 22:19:59 +0000
Message-ID: <271344.c2767545375@nixpkgs.nixlore.dev>
In-Reply-To: <271344@nixpkgs.nixlore.dev>
References: <271344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271344#issuecomment-2767545375
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone stumbling onto this page just wanting a quick and easy answer after googling "homarr nixpkgs",
This is the quick and dirty solution I found.
1. copy the `docker-compose.yml` off of https://homarr.dev/docs/getting-started/installation/docker
2. store this in a folder, mine is /etc/nixos/dockerimgs/homarr
3. run compose2nix -project=homarr https://github.com/aksiksi/compose2nix
4. comment out the appdata line in volumes, and change the `.sock` path  to be correct, i use podman
 ```
volumes = [      
   # "/etc/nixos/dockerimgs/homarr/homarr/appdata:/appdata:rw" 
     "/var/run/podman/podman.sock:/var/run/podman/podman.sock:rw"
    ];
```
5. add the generated docker-compose.nix to your imports
6. profit, homarr is running on port 7575!
