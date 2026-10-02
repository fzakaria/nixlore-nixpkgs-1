From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `pkgs.lua` resolve to lua 5.2.4 instead of a more modern version
Date: Fri, 02 Oct 2026 16:57:32 +0000
Message-ID: <323083.c5957221262@nixpkgs.nixlore.dev>
In-Reply-To: <323083@nixpkgs.nixlore.dev>
References: <323083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-5957221262
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something else to note is that there's also `pkgs.lua5` which also resolves to Lua 5.2.
I think that's much less defensible: as mentioned previously Lua is not very backwards-compatible, but `lua5` seems like it should mean "the latest version of Lua with major version 5". There shouldn't be a package that depends on `lua5` resolving to `lua5_2_compat`.

Another thing to mention is that NixOS is the only Linux distro I could find that handles lua like this. All other major distros require dependencies to mention the exact Lua version they depend on, and uses `lua` either as a virtual package (Debian-based), to mean "the latest Lua version" (Fedora, Arch), or doesn't provide a bare `lua` at all (Alpine, openSUSE).
