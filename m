From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restrict-suid-sgid: init
Date: Tue, 10 Jun 2025 15:19:57 +0000
Message-ID: <415579.c2959687332@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579#issuecomment-2959687332
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we create a drop-in, would we then overwrite services which explicitly allow this like
> 
> https://github.com/NixOS/nixpkgs/blob/99c220e4069bce82f83b6158c8242ef53307159b/nixos/modules/services/logging/logrotate.nix#L354
> ?

Indeed good catch. It might make sense to check all services for whether they have `RestrictSUIDSGID = false` set explicitly in nix and allow those too. That is why this is still a draft, i was sure i had overlooked some details!
