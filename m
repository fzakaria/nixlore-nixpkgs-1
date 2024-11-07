From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Thu, 07 Nov 2024 20:33:01 +0000
Message-ID: <350645.c2463159175@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2463159175
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You should also be able to run the patchShebangs script on the scripts. Does that work?
> 
> Not really. It'll fix the main script but all it's doing is download subsequent ones that will still fail because they're not patched [bluesky-social/pds@`main`/pdsadmin.sh#L22-L30](https://github.com/bluesky-social/pds/blob/main/pdsadmin.sh?rgh-link-date=2024-11-07T20%3A20%3A27Z#L22-L30)
> 
> Other way would be to patch the main script to use store path instead of downloading it but I wasn't sure if that's not too much change. But maybe that's a good idea to keep them locked to pds version

yeah I'd say vendor the scripts, you could even make a new pdsadmin script in-tree and replace the one in the repo with it if you want. Removing what's essentially `curl | bash` is a great idea in my book. Them being in the nix store is fine, since if you look at the history for the scripts folder, they're not really touched much.
