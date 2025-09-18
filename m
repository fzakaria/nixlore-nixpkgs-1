From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Thu, 18 Sep 2025 12:32:40 +0000
Message-ID: <277723.c3307207015@nixpkgs.nixlore.dev>
In-Reply-To: <277723@nixpkgs.nixlore.dev>
References: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723#issuecomment-3307207015
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not adding anything really concrete to the debate apart from I see this as an issue too. The RFC I wrote intends to provide a pattern to solve this using the [inversion of dependencies principle](https://github.com/NixOS/rfcs/pull/189/files#diff-affe4e9f48f8a72234137e9fef5716a687eeed3e8371abea976b3f2246227979R592) (at least that's one way to see it).

The idea would be to remove anything specific to nginx from modules wanting to configure a reverse proxy. To pick a concrete example, a "reverse proxy" contract would site between the Nextcloud module and the Nginx module, acting as an interface between them. This could mean in practice moving those `recommended*` settings in the contract and keeping `nginx` lean. This contract would allow also to have a reverse proxy on [other hosts](https://github.com/NixOS/rfcs/pull/189/files#diff-affe4e9f48f8a72234137e9fef5716a687eeed3e8371abea976b3f2246227979R53).

I've noticed this same inversion of dependencies in other areas, like databases. Why couldn't the final user create its own Postgres instance, and give some "handle" to it to Nextcloud that will then set it up using a contract?
