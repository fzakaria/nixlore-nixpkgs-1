From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix cross compilation
Date: Sun, 24 Mar 2024 23:39:31 +0000
Message-ID: <298001.r1956688445@nixpkgs.nixlore.dev>
In-Reply-To: <298001@nixpkgs.nixlore.dev>
References: <298001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298001#pullrequestreview-1956688445
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran into this issue too. gnupg was able to find `gpgrt-config` in a native scenario because it was on `$PATH`, being supplied as a buildInput. Specifying it directly in this way allows it to be found in a cross scenario as well.

Tested native `x86_64-linux`, `aarch64-linux`, and `x86_64-linux -> aarch64-linux`.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
