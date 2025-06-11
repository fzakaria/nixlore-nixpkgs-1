From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Wed, 11 Jun 2025 14:07:12 +0000
Message-ID: <381678.c2962983047@nixpkgs.nixlore.dev>
In-Reply-To: <381678@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#issuecomment-2962983047
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally just got stung by this specific issue (pr 23 on the zstd-nginx-module), home assistant's favicon seems to trigger the infinite loop and is really annoying to debug!

I didn't understand that the 'recommended' zstd options could have major unfixed bugs like this, like causing my nginx reverse proxy to hang until i kill the worker process. 

If we are going to keep this as an option, I would suggest we either include `worker_shutdown_timeout` or patch that bug, but it seems best to just adopt this PR.
