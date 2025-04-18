From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hipblas-common: fix and enable strictDeps
Date: Fri, 18 Apr 2025 21:40:17 +0000
Message-ID: <399731.c2816236817@nixpkgs.nixlore.dev>
In-Reply-To: <399731@nixpkgs.nixlore.dev>
References: <399731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399731#issuecomment-2816236817
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not needed at runtime ($out will not depend on it), but it needs to be in buildInputs so CMake finds it correctly.
Alternatively I could put a setupHook in rocm-cmake that takes care of registering it.
