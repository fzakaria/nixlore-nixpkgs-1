From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 13:58:10 +0000
Message-ID: <362637.c2674622818@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2674622818
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rstudio launches R via `/usr/bin/arch` to support multiple architectures (which we don't), and maybe arch itself or the many DYLD_* env vars passed to it mess up the library loading logic.

Not sure if this is the cause, but here's the link to the code:
https://github.com/rstudio/rstudio/blob/83cab09af7738ac5e801bcd7e8e611852cfd024e/src/node/desktop/src/main/session-launcher.ts#L77-L116
