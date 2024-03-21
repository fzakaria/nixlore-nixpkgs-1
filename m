From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji-15.0.0 openmoji-color 1.5hr build time
Date: Thu, 21 Mar 2024 13:59:00 +0000
Message-ID: <297644.c2012377264@nixpkgs.nixlore.dev>
In-Reply-To: <297644@nixpkgs.nixlore.dev>
References: <297644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297644#issuecomment-2012377264
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream `openmoji` changed their build system completely between 14 and 15, so the builds for openmoji 15 take a lot longer but have a lot more font features available as well. There isn't really anything we can do here in nixpkgs to make the build faster.
@fgaz The build has a (short) parallel build phase, but as the build tool (nanoemoji) is written in python the main part just takes a long time on a single CPU core. The `big-parallel` feature probably won't improve build times a lot either.
