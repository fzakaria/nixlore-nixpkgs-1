From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: incompatible with tablespace usage
Date: Tue, 29 Apr 2025 14:48:03 +0000
Message-ID: <395029.c2839212225@nixpkgs.nixlore.dev>
In-Reply-To: <395029@nixpkgs.nixlore.dev>
References: <395029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395029#issuecomment-2839212225
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari fwiw this is documented in the section about postgresql's service hardening in the manual: https://nixos.org/manual/nixos/stable/#module-services-postgres-hardening

I've been hesitant to make a dedicated option for this for two reasons:

* it's just a wrapper over `ReadWritePaths`: the module system allows you already to do these kinds of customizations.
* to me `extraTablespaces` (or similar naming) sounds like the module would create these for you which it absolutely doesn't (and - given the lack of state management in NixOS _shouldn't_)
