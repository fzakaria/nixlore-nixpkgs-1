From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Thu, 28 Nov 2024 09:14:47 +0000
Message-ID: <359755.c2505617661@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#issuecomment-2505617661
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay, I didn’t realize. So I guess the only way to override things like `angle_has_build` is [patching the source](https://github.com/google/angle/blob/2dc072ec71ccba7464600b8a84d6ef98623eb319/build_overrides/angle.gni#L8-L9)? (I don’t really understand the Chromium build system.)

Anyway, my best guess for the Bluetooth error is that LLVM 16 is too old. So I’d try on `staging`.
