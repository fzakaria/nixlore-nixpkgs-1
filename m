From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: siyuan
Date: Wed, 24 Apr 2024 08:22:05 +0000
Message-ID: <305131.c2074372308@nixpkgs.nixlore.dev>
In-Reply-To: <305131@nixpkgs.nixlore.dev>
References: <305131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305131#issuecomment-2074372308
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at the project, looks like it uses `pnpm` for lockfiles, which is unfortunate, as nixpkgs doesn't really support that officially. It also uses custom electron builder configs for different systems, which would complicate it a bit more. (Though, not many other source-built electron apps support anything other than linux)

We could put a generated `package-lock.json` in-tree, but NPM lockfiles take up too much space IMO.

I'll make an attempt at getting this to work, though.
