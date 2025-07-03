From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't include efivar and efibootmgr if hostPlatform.is32bit
Date: Thu, 03 Jul 2025 01:23:08 +0000
Message-ID: <420959.c3030014392@nixpkgs.nixlore.dev>
In-Reply-To: <420959@nixpkgs.nixlore.dev>
References: <420959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420959#issuecomment-3030014392
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we don’t support full NixOS on `i686-linux` these days, and never really did on 32‐bit ARM, I’m not sure we’d want to add a special case like this to work around problems.

Better would be to fix the code (e.g. using `%jd` and an `(intmax_t)` cast), preferably upstream, or for us to land https://github.com/NixOS/nixpkgs/pull/420063 which would give 64‐bit `off_t` at the expense of breaking ABI.
