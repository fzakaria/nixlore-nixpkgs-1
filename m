From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Thu, 14 Nov 2024 19:32:28 +0000
Message-ID: <355532.c2477250729@nixpkgs.nixlore.dev>
In-Reply-To: <355532@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#issuecomment-2477250729
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To simplify this PR I've reduced the scope by changing the PR title and body -- now it's not quite as complete, it's just dropping the dependency on target creeping in via libbfd. Other dependency creep can be solved in other PRs.

I've dropped the enableGoldPlugin and hasPluginAPI since they don't have users in nixpkgs anymore, if someone wants to disable this feature they can do so by passing `llvmPackages.override { libbfd = null; }`.
