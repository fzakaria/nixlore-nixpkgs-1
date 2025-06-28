From: "HU90m" <HU90m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sat, 28 Jun 2025 12:55:06 +0000
Message-ID: <406228.c3015233599@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3015233599
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan @SigmaSquadron I think this issue needs to be re-opened. The suggested changes to fix the issue don't seem to work. I've made the changes in https://codeberg.org/HU90m/rust_workspace_inheritance_test/commit/4999de7840e252c6c4093a99fe9ad40a3f156839 . (I also opened [a PR](https://codeberg.org/Frieder_Hannenheim/rust_workspace_inheritance_test/pulls/1) for visibility.)

It looks to me like the problem is due to packages from a workspace being placed at the top level of the vendor directory and not kept within their workspace.
