From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Fri, 15 Dec 2023 11:18:45 +0000
Message-ID: <273920.c1857711064@nixpkgs.nixlore.dev>
In-Reply-To: <273920@nixpkgs.nixlore.dev>
References: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920#issuecomment-1857711064
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, it's trying to load librustc_driver from the wrapper's lib directory, where it doesn't exist.  I wonder how rustfmt decides where to load that from.  Can we change that, or does the wrapper need to pass through lib?
