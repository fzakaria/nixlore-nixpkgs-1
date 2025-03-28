From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Fri, 28 Mar 2025 23:13:16 +0000
Message-ID: <393108.c2762811492@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2762811492
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problematic code (npmConfigHook) is called as a postPatch hook, which means that we actually have to do this as probably prePatch if we want to be sure about this! I'm going to just slap some || true clauses on it and call it a day since if the executables aren't in PATH they're not going to be required anyway :P
