From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiProlog: 9.2.5 -> 9.2.6, update dependencies
Date: Fri, 26 Jul 2024 19:40:56 +0000
Message-ID: <329891.c2253358979@nixpkgs.nixlore.dev>
In-Reply-To: <329891@nixpkgs.nixlore.dev>
References: <329891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329891#issuecomment-2253358979
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time looking over the sweep situation. What I understand is that the sweep module that is included in the swipl build will compile just fine without an emacs present, because it includes its own emacs module header and doesn't need to link to emacs.

To my understanding, emacs modules do not actually ever need a runtime dependency to emacs. Instead, emacs injects its environment into the module at load time. This allows compiled dynamic modules for emacs to be pretty flexible about how they are built and who loads them. Lucky us :)

I think it's probably fine to not even include emacs as an optional dependency, given the header file is already there. I would appreciate a confirmation that it works for you without the explicit emacs dependency though, if you're able.

Instead of outright removing the `extraLibraries` attribute, i've now made it so that using it gives you an error with a helpful message to tell you about the with* options and overrideAttrs.

I'll add myself as a maintainer :)
