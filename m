From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph 18.2.4 broken with cryptsetup/dmcrypt
Date: Tue, 13 Aug 2024 03:51:01 +0000
Message-ID: <334227.c2285289199@nixpkgs.nixlore.dev>
In-Reply-To: <334227@nixpkgs.nixlore.dev>
References: <334227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334227#issuecomment-2285289199
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I started doing some testing, but given how long Ceph takes to compile (don't get me started) I just shoved it into my hydra and stopped caring.
Turns out I shouldn't have picked the linked `607eb34b2c278566c386efcbf3018629cf08ccfd` from main, but instead `5df13b4197a10f0209a535a30ca9b9e5e6a12fdb` which is the patch that was backported onto the reef branch (with no release yet), so the patch didn't apply and me doing something else for an hour while hydra idled around was for naught.

I just grabbed the code from your linked PR and shoved it into my overlay (testing this on 24.05 still), and [the build process is looking good](https://hydra.shell.bsocat.net/build/18647/nixlog/14/tail) (IPv6 only) for now. Considering that building Ceph on my local 24 cores took half an hour, building with that hydra will likely take about two hours or more, so while I'll have my eyes on it for a bit to make sure it runs properly, I'll probably go to bed and get back to you in ~9h when it's built (at which point I'll be able to pull the exact build from hydra onto the server, making sure that the exact patches work).
