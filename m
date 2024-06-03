From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Mon, 03 Jun 2024 14:20:29 +0000
Message-ID: <286124.c2145328237@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2145328237
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m still not quite getting the ‘why’, just your ‘how’ @tilpner… Whose home directory are you attaching to if you set it to `$HOME`? Aren’t a lot of systemd services ran by users without home directories such as a user for just the service? I would have assumed it would have been best to set `$ABDUCO_SOCKET_DIR` to something in `/run` if it was a system-level service rather than using a `$HOME` from a not real user account.

I would like a better understanding of this since I wanted to look into switching a NixOS module to `abduco` from `tmux` to save a tiny bit on resources… especially since the server spawn into the session isn’t using any of the multiplexing features. In which case I was planning to set `$ABDUCO_SOCKET_DIR=/run/$SERVICE/$UID` rather than piling up in `/run/abduco/$MANY_UIDs`. 

I still feel like XDG is correct behavior as most applications adhere to it with users also expecting it & this seems more like an edge case. But as I also want this in the near-term future for a system service, I would like to understand as my naïve perspective sees this usage of `$HOME` as a hack & I want to understand why my perception is wrong.
