From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Thu, 02 May 2024 12:42:54 +0000
Message-ID: <302136.c2090406734@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2090406734
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stackcoder 
I think the mime-type mismatch is actually a 404 not found. In the old version of this package the `app.js` was not built correctly leading to nginx returning a 404 which has mime-type html resulting in the error you see. I've just tested the newest version, and it seems to be fixed.
Secondly I've also noticed that a few setting should probably either have a default or be set using `mkDefault` as currently some setups, mine included, need to use `mkForce` to set some options. I am planning on submitting a short pull request to fix this, just haven't come around to it yet.
