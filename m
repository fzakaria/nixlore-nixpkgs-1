From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Fri, 15 Mar 2024 13:16:46 +0000
Message-ID: <295650.c1999644480@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-1999644480
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some other place where Nix provides an `arch` binary? 

I am not aware of any. It should theoretically reside in `darwin.system_cmds`, but that is still at OS X 10.11 in Nixpkgs, so at least too old to have an aarch64-darwin build. Packaging a separate `unixtools.arch`, however, is probably not difficult, since its source is [a single file written in C](https://github.com/apple-oss-distributions/system_cmds/blob/main/arch/arch.c).
