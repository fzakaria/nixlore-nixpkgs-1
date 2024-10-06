From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: refactor stripping
Date: Sun, 06 Oct 2024 11:38:52 +0000
Message-ID: <346380.c2395405658@nixpkgs.nixlore.dev>
In-Reply-To: <346380@nixpkgs.nixlore.dev>
References: <346380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346380#issuecomment-2395405658
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the issue description with the additional pointers to the previous work. For me, there are two points from the previous discussion we should note:

- Ideally, we could integrate the stripping of all symbols (as opposed to debug symbols only) into the builder by setting some additional flags for the stdenv stripping. However, there [seem to be problems with doing so on Darwin](https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1253131708).
- [Previous experiments seemed to have unveiled breakage of some packages](https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1155882085) in case the Go strip flags are set, but there weren't any concrete examples for such package breakages. We should document that, if needed, the Go stripping can be disabled by adding `-s=0 `to the ldflags. We must ensure to add the default ldflags first.
