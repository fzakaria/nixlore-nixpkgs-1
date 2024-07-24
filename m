From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola-voices: extract from mbrola, allow language selection
Date: Wed, 24 Jul 2024 15:59:00 +0000
Message-ID: <329650.c2248377111@nixpkgs.nixlore.dev>
In-Reply-To: <329650@nixpkgs.nixlore.dev>
References: <329650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329650#issuecomment-2248377111
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could write `mbrola-voices` like this?
```nix
if languages == [ ] then src // { inherit meta; } else stdenv.mkDerivation { inherit src meta; /*...*/ }
