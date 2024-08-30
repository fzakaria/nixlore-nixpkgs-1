From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Default storage configuration is prone to sqlite database leaks
Date: Fri, 30 Aug 2024 13:48:12 +0000
Message-ID: <338339.c2321320431@nixpkgs.nixlore.dev>
In-Reply-To: <338339@nixpkgs.nixlore.dev>
References: <338339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338339#issuecomment-2321320431
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant quoting from "additional context":

> The upstream docker image seems to use a working directory separate from the media path.

I can see why this is an insecure default, and hadn't thought about it. I fear the (obvious) fix would be a breaking change needing user intervention: have `/var/lib/tandoor-recipes` be the working directory and `/var/lib/tandoor-recipes/media` be the default media folder.
