From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 16 Apr 2025 22:50:29 +0000
Message-ID: <383163.c2811024981@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2811024981
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utf8proc is an unconditional dependency of Poco Foundation and should be added to `propagatedBuildInputs`, see: https://github.com/pocoproject/poco/commit/b380b57d5d999444906e42754db13f87902a1794. Note how utf8proc is pulled in alongside pcre2 and zlib, which are both already propagated.

litebrowser only builds successfully because doesn't actually depend on Poco at all anymore, see: https://github.com/litehtml/litebrowser-linux/commit/374188250d6261ae9bbf7d8bec03d53e4e3f2245
