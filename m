From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: omcompiler
Date: Fri, 12 Apr 2024 12:54:21 +0000
Message-ID: <303599.c2051708151@nixpkgs.nixlore.dev>
In-Reply-To: <303599@nixpkgs.nixlore.dev>
References: <303599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303599#issuecomment-2051708151
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version just needs to be bumped. Newest is v1.22.3, while Nixpkgs is currently on v1.18, which contains a (now removed) dependency on `gs-netstream` (from the Graphstream library) which is not C++17 conformant (hence the error). See OpenModelica/OpenModelica#7619 for further context. Could also pass `CXXFLAGS=-std=c++14` somewhere (if OpenModelica staying on this specific version is important for reasons unbeknownst to me) but we may as well just take the chance to update.
