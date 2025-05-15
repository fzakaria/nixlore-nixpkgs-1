From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: fix cross
Date: Thu, 15 May 2025 06:26:35 +0000
Message-ID: <407238.c2882703190@nixpkgs.nixlore.dev>
In-Reply-To: <407238@nixpkgs.nixlore.dev>
References: <407238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407238#issuecomment-2882703190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, let's get to the real issue. The project contains "mpy-cross", used to turn scripts into precompiled bytecode. This compiler runs as part of the build process. I imagine package users also use it. So, to perform a cross build, we must get `mpy-cross` from the native build.
To do so, it would be easiest to patch https://github.com/micropython/micropython/blob/master/mpy-cross/mpy_cross/__init__.py#L64 to return a reference to `${lib.getExe' buildPackages.micropython "mpy-cross"}`
