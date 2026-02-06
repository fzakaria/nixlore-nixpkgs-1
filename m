From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vanilla cryptsetup doesn't have access to systemd-cryptsetup plugins (FIDO2, pkcs11, tpm2))
Date: Fri, 06 Feb 2026 01:10:07 +0000
Message-ID: <265366.c3857253530@nixpkgs.nixlore.dev>
In-Reply-To: <265366@nixpkgs.nixlore.dev>
References: <265366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265366#issuecomment-3857253530
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens FYI, we're trying to tackle this now. The problem we're running into is closure size since we have to include systemd in the closure of cryptsetup now (and, notably, it's used in initrds that don't include systemd). Would a separate cryptsetupWithSystemd package to solve this work?
