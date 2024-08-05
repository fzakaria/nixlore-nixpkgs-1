From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Mon, 05 Aug 2024 15:20:25 +0000
Message-ID: <330316.c2269330584@nixpkgs.nixlore.dev>
In-Reply-To: <330316@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#issuecomment-2269330584
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To expand a bit, the problem with this sort of thing is that it's very difficult later to tell when it can be removed.  By setting this globally instead of setting it for individual packages that need it, we're effectively stuck with it forever, because it's impossible to tell if removing it is going to break any packages.  If we mark packages individually, it's very easy to tell in future when those markings can be removed.

This isn't a theoretical concern: something similar was done for pkgsMusl — some compatibility headers were added globally, instead of fixing individual affected packages, and now, even though we've discovered that the presence of those headers actually causes problems for other packages, it's impossible to know what the fallout would be of removing it.  Let's not repeat this mistake.
