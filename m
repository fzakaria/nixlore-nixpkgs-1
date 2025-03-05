From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Wed, 05 Mar 2025 14:31:39 +0000
Message-ID: <386167.c2701115426@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#issuecomment-2701115426
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I'm guessing, but I think he means that `MEDIA_ROOT` is special because we need to use this location to serve media, via a reverse proxy. At least that is the suggested setup. Therefore it's an environment variable that is pretty important to the functioning of the service. More so than e.g. `DEBUG`. From the option description is not immediately clear where `MEDIA_ROOT` is. 

At the same time it is an environment variable that is okay for the default setup and can be adjusted without many issues. Maybe some more documentation could help.
