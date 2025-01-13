From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 08:35:07 +0000
Message-ID: <373209.c2586490026@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2586490026
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you reference us to that patch? I suspect that the way Lua packages are tested for existence in the lua environment is what makes this fail (at least nowadays).

It was Void related, but it was an issue with assuming the Rust output target directory (which is different for native builds vs. cross compiling). The patch I ended up using just forces always using an architecture specific output directory: https://github.com/sile-typesetter/sile/pull/2178/files

Do you have an error related to searching for Lua packages? We're using *two* methods to try to find them, one asking `luarocks` for a manifest if it has one, and if that fails just blinding trying to load the module into a Lua VM to see if that succeeds (because some systems do install Lua modules to a usable search path but fail to regenerate the manifest.
