From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Wed, 26 Mar 2025 10:11:45 +0000
Message-ID: <392965.c2753874135@nixpkgs.nixlore.dev>
In-Reply-To: <392965@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#issuecomment-2753874135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile should be patched to allow any CC. For example, on Darwin where clang is the default:

       > gcc -Wall -Wextra -O3 -std=c11 -pthread -D_GNU_SOURCE -D_DEFAULT_SOURCE -c krep.c -o krep.o
       > make: gcc: No such file or directory
       > make: *** [Makefile:86: krep.o] Error 127
