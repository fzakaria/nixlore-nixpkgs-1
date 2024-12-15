From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: Build with native go compiler
Date: Sun, 15 Dec 2024 22:03:00 +0000
Message-ID: <365234.c2544122615@nixpkgs.nixlore.dev>
In-Reply-To: <365234@nixpkgs.nixlore.dev>
References: <365234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365234#issuecomment-2544122615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's no need for any CGO features.

In fact there is: https://pkg.go.dev/net#hdr-Name_Resolution. With CGO the native, glibc based resolver is used, which do support more features than the go based resolver. While this is not relevant for the majority of the users, disabling CGO doesn't provide much benefit either. Upstream might be inclined to disable CGO to produce a static binary that's easier to redistributed, but that's never a problem with nix.
