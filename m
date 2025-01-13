From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 12:34:15 +0000
Message-ID: <373209.c2586988314@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2586988314
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an error related to searching for Lua packages? We're using _two_ methods to try to find them, one asking `luarocks` for a manifest if it has one, and if that fails just blinding trying to load the module into a Lua VM to see if that succeeds (because some systems do install Lua modules to a usable search path but fail to regenerate the manifest.

Yes, if there is no Lua in $PATH. https://paste.fliegendewurst.eu/NjpAnb.log
```
checking for a Lua interpreter with version >= 5.1... none
configure: error: cannot find suitable Lua interpreter
```
When cross-compiling, should we just put the equivalent native Lua there? Or does that not make sense?
