From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Mon, 06 Jan 2025 14:28:41 +0000
Message-ID: <370711.c2573226749@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2573226749
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We’re still shipping complex JIT runtimes and application frameworks that were already EOL five to seven years ago? We should probably remove the old Mono versions, not fix them…

I wouldn't object to that, but there are a bunch of leaf packages here.  We'd want to at least consult the maintainers.

So far it looks like this PR will fix builds of 15 packages.  The remaining are either existing failures unrelated to GCC 14 (`snapdragon-profiler`), or due to `mono4` still being broken (something crashes during the build).
