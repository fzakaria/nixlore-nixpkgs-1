From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix build failure on darwin
Date: Fri, 22 Mar 2024 10:49:10 +0000
Message-ID: <297968.c2014825984@nixpkgs.nixlore.dev>
In-Reply-To: <297968@nixpkgs.nixlore.dev>
References: <297968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297968#issuecomment-2014825984
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, using `xcbuild.xcbuild` instead of just `xcbuild` avoids the headers getting mixed up between different versions of `apple_sdk`, solving the problem with `go-ieproxy` above. I am not entirely sure what makes it work, as far as I see the only difference between the outputs of both is that most of the binaries in `xcbuild` are just symlinks to the outputs in `xcbuild.xcbuild`.
