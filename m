From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box64: add option for apple silicon
Date: Mon, 02 Sep 2024 20:41:32 +0000
Message-ID: <337672.c2325284729@nixpkgs.nixlore.dev>
In-Reply-To: <337672@nixpkgs.nixlore.dev>
References: <337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337672#issuecomment-2325284729
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `avx_intrinsics` test was only added with 0.3.0, so pre-0.3.0 working makes sense. If you just want to get past the failure, you can also override `doCheck = false;` (same indentation level as `cmakeFlags`).

As for the error, I couldn't replicate it on my hardware (RK3399 SOC, not an M1 MacBook). Can you check your page size with `getconf PAGESIZE` or `getconf PAGE_SIZE`? There's an upstream issue about the test failing on 16k pagesize systems, maybe this just affects the build on your system in general. As to why it would then work when you build it "manually" (I assume outside of a Nix build, either with `nix-shell`'d tools or using another distro's build tools), I'm not sure. Maybe it's flaky, or something is patched somewhere if you're not using tools from Nix? Hard to say without more details & access to hardware.
