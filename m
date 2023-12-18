From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram --set PERL5LIB is incompatible with perl -T
Date: Mon, 18 Dec 2023 15:59:34 +0000
Message-ID: <263396.c1860895254@nixpkgs.nixlore.dev>
In-Reply-To: <263396@nixpkgs.nixlore.dev>
References: <263396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263396#issuecomment-1860895254
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's the same issue -- Nix wiggles some environment variables so that Perl knows where to find its libraries, and `-T` tells it to (among other things) ignore those environment variables and use the compiled-in `@INC`, so this manifests as perl scripts being unable to find perl libraries that are ostensibly in their dependency closure.
