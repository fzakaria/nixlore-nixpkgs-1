From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't include efivar and efibootmgr if hostPlatform.is32bit
Date: Sat, 06 Sep 2025 00:12:49 +0000
Message-ID: <420959.c3260105765@nixpkgs.nixlore.dev>
In-Reply-To: <420959@nixpkgs.nixlore.dev>
References: <420959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420959#issuecomment-3260105765
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch looks incorrect, as it will truncate 64‐bit `off_t` to 32 bits on 32‐bit platforms, breaking LFS/INO64, something the codebase [explicitly opts into](https://github.com/rhboot/efivar/blob/68daa04654acbe1bbaa17ebfc23c371b39e69c6b/src/include/defaults.mk#L37). I’m surprised it was merged. The `%jd` and `intmax_t` I suggested is the reliable way to accomplish this. I don’t think we should fetch a known‐broken patch.
