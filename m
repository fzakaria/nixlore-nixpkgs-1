From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Fri, 09 May 2025 12:38:08 +0000
Message-ID: <393363.c2866389871@nixpkgs.nixlore.dev>
In-Reply-To: <393363@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#issuecomment-2866389871
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the origin for the compilation error is that Nix strips symbols from libraries and executables that are required by the runtime system. I would like to tailor `stripDebugFlags` so that exactly the required features of the runtime system are preserved, however this is tedious and hard to debug. Hence, I disabled stripping altogether.

For future reference: `stripDebugFlags = [ "--keep-section-symbols" ];` is required to preserve unused section labels that are relocated later.

Furthermore, I tested the compilation of the minimalistic hello world module as an internal package test.
