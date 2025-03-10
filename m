From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass-ng: init at 0.0.22
Date: Mon, 10 Mar 2025 23:10:44 +0000
Message-ID: <352574.c2712050529@nixpkgs.nixlore.dev>
In-Reply-To: <352574@nixpkgs.nixlore.dev>
References: <352574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352574#issuecomment-2712050529
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes - but it is rather difficult to verify that the node_modules are not tampered with.


Build yourself: 

git clone http://github.com/paepckehh/yopass-ng 
go mod tidy
(go offline) 
cd cmd/yopass-ng
go build 
sha256sum yopass-ng 
...

hydra builds from github and plain source code, there is no pre-build blob, no binary, no obfuscated code in the repo, everything is open, clean source code & reproduce able within the repo

checkout the upstream (node) source, node build, diff 

the node supply chain itself is always hard to review (agile, many distributed sources, ...) - so even with many eyes on the upstream yopass, there is no protection for open source supply chain attac (aka polyfill-style) during build time

so wildly fetching everything at build time is a problem

here you have all resources clear text, pinned down, reproduce able, review able, read able and signed - static - offline 

after checkout you can build and run 100% reproduce able & offline (!) no more build or run time surprises 

if you do not trust the hydra build environment golang compiler to inject anything, checkout the source code, build yourself and diff the binaries (hashes...) 

if you have real security requirements (gov, mil, industry, ...) never choose a project with a single line javascript (node,...) client or server side
