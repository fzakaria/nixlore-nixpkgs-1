From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 14:18:31 +0000
Message-ID: <348973.c2416985053@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#issuecomment-2416985053
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, they merely contain empty dirs which are probably intended to pre-create those dirs in global-FHS package managers but that's of little relevance for us.

I think I'd be happier with an exclusionary solution; excluding `/var` specifically from the fhsenv to allow bind-mounting.

I really don't like to break expectations for packages put into buildFHSEnv.
