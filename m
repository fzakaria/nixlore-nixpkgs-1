From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: build in hydra
Date: Sat, 05 Apr 2025 03:21:25 +0000
Message-ID: <396026.c2780170392@nixpkgs.nixlore.dev>
In-Reply-To: <396026@nixpkgs.nixlore.dev>
References: <396026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396026#issuecomment-2780170392
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted all but the main wrapper setting. AFAIU this will build wrapped derivations for all from-source flavors. For Linux, the overhead will be very minimal since most files in the wrapped derivation are symlinks to the original. For Darwin, the overhead is higher because the wrapper has to copy a lot of files into the new wrapped derivation (the total output size is ~100Mb).
