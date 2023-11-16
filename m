From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withCompressInstall flag
Date: Thu, 16 Nov 2023 22:10:10 +0000
Message-ID: <267946.c1815394037@nixpkgs.nixlore.dev>
In-Reply-To: <267946@nixpkgs.nixlore.dev>
References: <267946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267946#issuecomment-1815394037
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've explicitly included gzip in the dependencies for the default case now.

You placed that in the `buildInputs` rather than in `nativeBuildInputs`. Since `gzip` only includes cli programs, I would assume, that emacs does not need those during runtime to decompress files but would use a linked library for that.
