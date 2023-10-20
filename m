From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-file: init at 1.0.0
Date: Fri, 20 Oct 2023 01:26:10 +0000
Message-ID: <262046.r1688991662@nixpkgs.nixlore.dev>
In-Reply-To: <262046@nixpkgs.nixlore.dev>
References: <262046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262046#pullrequestreview-1688991662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't able to connect the extension to pass to test it properly. Though makefile was provided by the author and I used it to build the package.

using `nix-shell` and pointing nixpkgs to the source root works for me.
```console
$ cd nixpkgs-srcroot
$ nix-shell -p 'pass.withExtensions(e: with e; [ pass-file ])' -I nixpkgs=`pwd`
$ source <(sed '/exec/d' `which pass`)
$ ls $SYSTEM_EXTENSION_DIR
file.bash
```
was able to remove a couple of inputs as well.
