From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sturmflut: init at 0-unstable-2023-04-25
Date: Mon, 03 Jun 2024 10:55:54 +0000
Message-ID: <316460.c2144896197@nixpkgs.nixlore.dev>
In-Reply-To: <316460@nixpkgs.nixlore.dev>
References: <316460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316460#issuecomment-2144896197
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see platforms was recently changed from unix (which includes darwin) to linux, well done 👍 as the package unfortunately does not build on darwin as:
* it hardcodes CC to `gcc` which can be mitigated using `makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];`
* but then errors with `sys/sendfile.h` not being found

Might be nice to raise awareness about those issues upstream if there is interest in supporting darwin.
