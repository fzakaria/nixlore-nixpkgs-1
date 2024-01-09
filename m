From: "tobalr" <tobalr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Tue, 09 Jan 2024 12:30:15 +0000
Message-ID: <279426.c1882986907@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1882986907
X-GitHub-Login: tobalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this by running `sudo nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/pull/279426/head.tar.gz switch` 
Running `insync start` starts insync and the program syncs the files without the /etc/mtab errors. 
One thing I noticed was that `insync start` does no longer terminate right away, but first when the insync application is quitted. 
I can see from the changes that this is intended behaviour. Running insync with `start_daemon` will start insync, but will result in /etc/mtab errors. 


All in all - this workaround makes insync work better than before.
