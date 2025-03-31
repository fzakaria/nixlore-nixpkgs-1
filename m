From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 31 Mar 2025 23:08:26 +0000
Message-ID: <392938.c2767620889@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#issuecomment-2767620889
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've adapted the approach to use `pkgs.srcOnly`.

> I feel like all the allowAliases stuff isn't necessary? Unless your concern is that it will get picked up by Hydra. 

My fear is not that hydra will recurse into and pick up the attributes, but that explicit internal use of it in nixpkgs could become popular. I'd rather deny it from the start rather than add additional toil to reviews
