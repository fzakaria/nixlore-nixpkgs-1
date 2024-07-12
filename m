From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 00:59:54 +0000
Message-ID: <325540.c2224233757@nixpkgs.nixlore.dev>
In-Reply-To: <325540@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#issuecomment-2224233757
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to deal with that we'll need to use postPatch to manually patch the Makefile

Oh, I see. For the llama part, you can set `cmakeFlags = [ (lib.cmakeBool "LLAMA_NATIVE" false) ]`, but yes, seems like you won't be able to avoid some patching. Not having those removed can be considered a bug on nixpkgs side, but it's ok to handle that in a separate PR if you'd rather
