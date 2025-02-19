From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Wed, 19 Feb 2025 22:35:23 +0000
Message-ID: <347792.c2669915459@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2669915459
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I suppose a different solution would be to restore `OPENGL_DRIVER` (and `OPENGL_DRIVER_32`) as environment variables, and set them to x86_64 and x86 versions of mesa instead of native versions; that would result in aarch64 programs running inside muvm being broken instead, but there wouldn't be much reason to run them there instead of natively anyway.

Personally I still think the rootfs solution is probably cleaner, though. Perhaps it could be integrated into the `fex` package's default `Config.json`.
