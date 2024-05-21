From: "jshort" <jshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to skip/ignore a unit test failure
Date: Tue, 21 May 2024 23:17:56 +0000
Message-ID: <313437.c2123581065@nixpkgs.nixlore.dev>
In-Reply-To: <313437@nixpkgs.nixlore.dev>
References: <313437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313437#issuecomment-2123581065
X-GitHub-Login: jshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `doCheck = false` on all relevant derivations should do the trick

Thanks, that worked great. I noticed a lot of python modules have:

`doCheck = !stdenv.isDarwin;` which tells me maybe the tests don't work reliably on MacOS (where I am building).
