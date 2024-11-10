From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconv: fix android cross-compile
Date: Sun, 10 Nov 2024 17:54:44 +0000
Message-ID: <354895.c2466826270@nixpkgs.nixlore.dev>
In-Reply-To: <354895@nixpkgs.nixlore.dev>
References: <354895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354895#issuecomment-2466826270
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably want `lib.optionalAttrs (stdenv.hostPlatform.libc == "bionic") { hardeningDisable = [ "fortify" ] }` at the end of the libiconv definition
