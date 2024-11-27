From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Ant from source
Date: Wed, 27 Nov 2024 23:10:19 +0000
Message-ID: <353512.c2504960268@nixpkgs.nixlore.dev>
In-Reply-To: <353512@nixpkgs.nixlore.dev>
References: <353512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353512#issuecomment-2504960268
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want a fully-featured version of Ant, we'll need to package [all of these dependencies](https://ant.apache.org/manual/install.html#librarydependencies):
- [ ] jakarta-regexp
- [ ] jakarta-oro
- [ ] junit
- [ ] netrexx
- [x] commons-logging (`commonsLogging`)
- [ ] log4j
- [ ] commons-net
- [x] bcel (`commonsBcel`)
- [ ] jakarta.mail
- [x] jdepend (`jdepend`)
- [ ] xerces resolver
- [ ] jsch
- [ ] JAI
- [ ] xz-java

(I excluded the ones which solely provided a `script` task; those are an exercise for later.)

We probably don't need all of these (the network stuff won't be useful when building a derivation, for example), but we'll need several if we want something comparable to Ant's binary distribution.
