From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-bootstrap: cmake and zip should be propagatedNativeBuildInputs
Date: Mon, 02 Dec 2024 22:30:59 +0000
Message-ID: <359822.c2513101442@nixpkgs.nixlore.dev>
In-Reply-To: <359822@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822#issuecomment-2513101442
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the issue just now is that cmake is build for arm64 when cross compiling from an x86 machine. But I am also wondering why does this need to be a propagating build input? If a build system is required for an ecosystem than either a builder or a build hook should be used

luarocks accepts "cmake" as a build format https://github.com/luarocks/luarocks/wiki/Rockspec-format#cmake so luarocks might decide to run cmake at runtime. Asking the luarocks maintainer, he thought this was actually not a good idea/advised and I think we only had one package (luv) which used to relied on it and then we worked around that because it was not practical. So if that helps you/we could drop cmake from the propagatedNativeBuildInputs
