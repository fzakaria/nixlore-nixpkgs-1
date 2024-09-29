From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youki: fix cross compilation
Date: Sun, 29 Sep 2024 17:07:16 +0000
Message-ID: <345297.c2381429104@nixpkgs.nixlore.dev>
In-Reply-To: <345297@nixpkgs.nixlore.dev>
References: <345297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345297#issuecomment-2381429104
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`youki` depends on `nc`, which runs `getconf` at build time: https://github.com/XuShaohua/nc/blob/2e358d81fe58f3913d438308986865d7754f960c/build.rs#L11. The `getconf` binary already in PATH (which is shouldn't be in, this is another problem) is from host platform glibc thus we need to explicitly add one from build platform.
