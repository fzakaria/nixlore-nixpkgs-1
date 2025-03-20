From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Thu, 20 Mar 2025 16:15:18 +0000
Message-ID: <390192.c2740999152@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2740999152
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what it would take to modify `stdenv` either, but I notice it has several attributes that seem similar at a surface level (`is32bit`, `isAarch64`, etc.).  At first glance, its implementation is... complicated, but I think it is ultimately a recursive atterset and already depends on `lib` so putting your function in an `isCross` attribute at least seems plausible?

In the absence of being able to detect emulation, are there any comments on the proposal to add an `enableBuildingUnderEmulation ? true` argument to `mixRelease`?
