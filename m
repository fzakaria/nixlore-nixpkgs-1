From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 15:57:57 +0000
Message-ID: <370353.c2569458086@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2569458086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I definitely think someone needs to work upstream to link with system libraries like other Rust packages do.

The problem here is that rust bindings are generated against them. They might be compatible with the next 4 updates and with the 5th we get incomprehensible linking and compiler errors I have zero capacity to work on or fix within a reasonable timeframe. Crates ending with -sys have the same problem but usually seem to work good enough across updates. 

I mean sure, we can go that route and pray for the best but as soon as there is any issue with compiling against a newer library, I can only offer to remove the code again as I am missing time and skills to adequately fix those issues.
