From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Thu, 13 Jun 2024 18:13:55 +0000
Message-ID: <318620.c2166483594@nixpkgs.nixlore.dev>
In-Reply-To: <318620@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#issuecomment-2166483594
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When trying to use this version to crack a `yescrypt` hash, it tells me he cannot find any `john.conf` in the nix store `/share/john` directory. `fopen: /nix/store/slkgvc2kkpiiz5pgyjjgzgpgqka70y2w-john-rolling-2404/share/john/john.conf: No such file or directory`
> 
> And when I setup a local `--config=john.conf` replacement, it seeks for a `dumb16.conf` which he doesn't find either. I'm not really familiar with how john works internally, but it seams some files are missing from the install phases ?

this should be fixed now, this was covered by the steps in the `postPath` phase, which I had removed together with the patches, despite still being needed.

I added them back and tried it out, it no longer asks for the config file
