From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 22:18:15 +0000
Message-ID: <318614.rc1699163961@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.34a2b7ae9f77@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.34a2b7ae9f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699163961
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> In Waf we have waf and waf.hook. This way a rebuild of waf is avoided.

Yeah I guess not urgent for this PR, but this could help with tinkering with the local overrides. E.g. if you're iterating on the hook you get different latency if it's `cudaPackages.saxpy.override { cmake = myCustomCmake; }` (build cmake) and `cudaPackages.saxpy.override { cmakeHook = myCustomCmakeHook; }` (copy the bash script into the store)

But also then we probably want to replace `nativeBuildInputs = [ cmake ]` with `nativeBuildInputs = [ cmakeHook ]`, `cmakeHook` propagating `cmake`, otherwise it's just annoying to write both
