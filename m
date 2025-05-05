From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] LPCNet: 0.5 -> 0.5-unstable-2025-01-19
Date: Mon, 05 May 2025 14:26:50 +0000
Message-ID: <404338.c2851191104@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338#issuecomment-2851191104
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the offending test: https://github.com/drowe67/LPCNet/blob/v0.5/CMakeLists.txt#L220

It is used unconditionally and so I think we should add definitely add it to `nativeCheckInputs`.

I am confused about why the test passes on `x86_64-linux` despite `sox` not being part of the build closure.
