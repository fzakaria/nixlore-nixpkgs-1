From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: propagate host /etc if nested
Date: Sat, 16 Dec 2023 07:51:00 +0000
Message-ID: <274651.c1858753200@nixpkgs.nixlore.dev>
In-Reply-To: <274651@nixpkgs.nixlore.dev>
References: <274651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274651#issuecomment-1858753200
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ro_mounts` comes too late in the argument sequence, in particular after `/etc/ld.so.conf` and `/etc/ld.so.cache`. It also feels a bit silly to make `/etc` a tmpfs, only to paper over that with another mount later, though I suppose there's no actual harm in that part.

Once you move it backward in the argument sequence, though, you're going to run into issues with the `symlinks` entries generated for the `/.host-etc` case. The best solution is probably to put all the etc code in a big `if`, and have an extra variable for the argument to set up `/etc`, depending on the circumstances.
