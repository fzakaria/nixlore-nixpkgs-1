From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 16 Apr 2025 23:11:29 +0000
Message-ID: <383163.c2811068796@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2811068796
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other packages touched by this PR that depend on Poco but build without utf8proc do so because they don't use CMake to find Poco. This works because utf8proc is not part of the Poco public API, and therefore probably shouldn't be part of the CMake link interface, but this is an upstream Poco issue and we should still propagate utf8proc because this is what upstream expects.

edit: it looks like this applies to the PCRE2 and zlib dependencies as well and an upstream fix could allow us to get rid of propagation for these too.
