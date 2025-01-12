From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup systemd service fails to start: Config file has leading content, please remove everything
Date: Sun, 12 Jan 2025 18:58:51 +0000
Message-ID: <373147.c2585879774@nixpkgs.nixlore.dev>
In-Reply-To: <373147@nixpkgs.nixlore.dev>
References: <373147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373147#issuecomment-2585879774
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had thought that the trace was referring to the actual config file and not the implementation.
The config file is located at `/var/lib/nextcloud/config/config.php` (on default options).

You want to remove sensitive data, like passwords, secret keys, smtp infos etc pp.


The issue is not reproducible for *me* on https://github.com/NixOS/nixpkgs/commit/130595eba61081acde9001f43de3248d8888ac4a
So what is "latest" unstable for you? 

Is your config available somewhere in public, so that one can try to reproduce your config (is https://github.com/robert-elles/mynixos correct)?


If you wouldnt have deleted the bug template you would have been asked for more infos that are useful for repro, and given hints about pinging maintainers etc (those templates are there for reason, and that is not to delete them :slightly_smiling_face: ).


**edit**: As it seems you are doing some impure stuff, i am not able to build your system locally .

```
nixos-rebuild build --flake github:robert-elles/mynixos#falcon
building the system configuration...
error: getting status of '/home/robert/code/jules': No such file or directory

```
