From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-bootstrap: cmake and zip should be propagatedNativeBuildInputs
Date: Fri, 29 Nov 2024 10:04:29 +0000
Message-ID: <359822.c2507475844@nixpkgs.nixlore.dev>
In-Reply-To: <359822@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822#issuecomment-2507475844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto the issue just now is that cmake is build for arm64 when cross compiling from an x86 machine. But I am also wondering why does this need to be a propagating build input? If a build system is required for an ecosystem than either a builder or a build hook should be used. Propagating pulls in cmake in places where they are not required. This is different from python libraries.
