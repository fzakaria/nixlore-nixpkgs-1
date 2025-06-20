From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Fri, 20 Jun 2025 08:31:36 +0000
Message-ID: <417331.c2990266583@nixpkgs.nixlore.dev>
In-Reply-To: <417331@nixpkgs.nixlore.dev>
References: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331#issuecomment-2990266583
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it just takes an insanely long time for the Deno buildPhase

deno naturally has a long build time because it's a big project & crucially it has a lot of linking to do which is pretty slow. Compiling doesn't take too long on my 32 thread machine but then it's stuck on 1-2 threads linking for like 10 minutes+

We could switch out the linker but it's best to follow upstream & most users will get a copy from the cache when things are working correctly.
