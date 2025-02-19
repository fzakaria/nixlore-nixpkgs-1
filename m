From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Wed, 19 Feb 2025 08:30:34 +0000
Message-ID: <381448.c2667903528@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2667903528
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change with go 1.24: the [ldflags](https://pkg.go.dev/cmd/link) have changed a bit.
It now says `-s` implies `-w`.
That might be needed to be accounted for in the `buildGoModule` which defaults to having both `-s` and `-w`
