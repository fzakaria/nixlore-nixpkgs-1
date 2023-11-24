From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Avoid allocating intermediate attrset when parsing skeleton list
Date: Fri, 24 Nov 2023 04:54:26 +0000
Message-ID: <269559.c1825146269@nixpkgs.nixlore.dev>
In-Reply-To: <269559@nixpkgs.nixlore.dev>
References: <269559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269559#issuecomment-1825146269
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `{ "1" = ...; }.${toString (length l)}` constructs like is an anti-pattern & an eye sore that possibly encourages others to build in the same style (I just refactored away another occurrence of the same pattern from a critical path).
It doesn't matter (much) for performance in this instance, but it does in general.
