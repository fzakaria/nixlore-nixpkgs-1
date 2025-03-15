From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: use the monthly release version by default
Date: Sat, 15 Mar 2025 10:19:56 +0000
Message-ID: <389819.c2726419052@nixpkgs.nixlore.dev>
In-Reply-To: <389819@nixpkgs.nixlore.dev>
References: <389819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389819#issuecomment-2726419052
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this affect the automatic update script? I guess backporting the updates to the stable branch will results in conflict; the update script updates `version` and `sha256` following the line `thunderbird = common {`, but the corresponding line of stable branch would be `thunderbird-latest = common {`, because the stable branch should default to the ESR version, at least until 25.05.

Just changing `thunderbird = thunderbird-esr` to `thunderbird = thunderbird-latest` would be easier.
