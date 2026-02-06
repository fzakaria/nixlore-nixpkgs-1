From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vanilla cryptsetup doesn't have access to systemd-cryptsetup plugins (FIDO2, pkcs11, tpm2))
Date: Fri, 06 Feb 2026 01:42:20 +0000
Message-ID: <265366.c3857373078@nixpkgs.nixlore.dev>
In-Reply-To: <265366@nixpkgs.nixlore.dev>
References: <265366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265366#issuecomment-3857373078
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@colemickens](https://github.com/colemickens) FYI, we're trying to tackle this now. The problem we're running into is closure size since we have to include systemd in the closure of cryptsetup now (and, notably, it's used in initrds that don't include systemd). Would a separate cryptsetupWithSystemd package to solve this work?

I think a separate cryptsetupWithSystemd package may be redundant here.

I just thought about it for a moment. Since `withLuks2ExternalTokens ? !stdenv.hostPlatform.isStatic`, perhaps it could be changed to `withLuks2ExternalTokens ? (!stdenv.hostPlatform.isStatic && ???.isMinimal）`

BTW，because this is done via RPATH only, systemd is not pulled into cryptsetup’s closure, and initrds without systemd are unaffected.

I’m not entirely sure under which circumstances disabling withLuks2ExternalTokens would be preferable, so ...
