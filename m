From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_bash-language-server_5.4.0_=E2=86=92_5.4.3?=
Date: Thu, 16 Jan 2025 08:59:19 +0000
Message-ID: <374172.c2594935367@nixpkgs.nixlore.dev>
In-Reply-To: <374172@nixpkgs.nixlore.dev>
References: <374172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374172#issuecomment-2594935367
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar issues when using `pnpm deploy` for other packages: https://github.com/pnpm/pnpm/issues/5315. I resorted to using `pnpm build` then cleaning up most of the files we don't need to distribute, with the help of `pnpm prune --prod --ignore-scripts` and deleting files like `.ts`, `.map` and whatever you can find that takes up a lot of space.

~~But in your case `pnpm compile` should run `tsc -b`, it's surprising that this steps fails.~~
Edit: nevermind, I see it failing for you in the install phase where you call `pnpm deploy` so pretty sure you have the same issue as I linked.
