From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NGINX: Add RATE LIMITING
Date: Fri, 28 Mar 2025 10:02:58 +0000
Message-ID: <393921.c2760795513@nixpkgs.nixlore.dev>
In-Reply-To: <393921@nixpkgs.nixlore.dev>
References: <393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393921#issuecomment-2760795513
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no hard feelings on either option (leaving as it is or adding options, as I am not a nginx module maintainer here).

But in general, the issue is that the community can (and likely should not) reproduce all the available options every upstream product has, because that is basically not maintainable on the long run. The will get out of sync, new options will not be added, olds not removed, etc.

A lot of newer modules are introducing a generic `settings`, which is the basically a generic unchecked replicate of the configuration. The benefit on nix is side is, that we don't have to copy all the options and keep them in sync with upstream.
If the product has a check config option, it can then also be used for checking if the generated config is fine. That is a very useful and maintainance friendly pattern for nixos folks.
