From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunxi-tools during cross-compilation
Date: Wed, 15 Jan 2025 16:10:15 +0000
Message-ID: <374078.c2593343787@nixpkgs.nixlore.dev>
In-Reply-To: <374078@nixpkgs.nixlore.dev>
References: <374078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374078#issuecomment-2593343787
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During cross builds there is no pkg-config, but instead `${stdenv.cc.targetPrefix}pkg-config`. You need to patch the build system to use that instead.
