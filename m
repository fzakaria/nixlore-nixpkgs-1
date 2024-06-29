From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imhex run failure.
Date: Sat, 29 Jun 2024 21:55:33 +0000
Message-ID: <309532.c2198354216@nixpkgs.nixlore.dev>
In-Reply-To: <309532@nixpkgs.nixlore.dev>
References: <309532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309532#issuecomment-2198354216
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixed with https://github.com/ocornut/imgui/pull/7562.

The PR was merged into `imgui` 1.90.6, but `imhex` 1.33.2 contains a vendored `imgui` 1.90.4, which doesn't contain the fix.

My guess is that updating `imhex` from the current 1.33.2 in nixpkgs to the latest version upstream (1.35.3 as of today) should fix the issue, as the latter contains a vendored `imgui` updated to version 1.90.8, which should contain the fix.
