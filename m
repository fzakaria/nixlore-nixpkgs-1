From: "Sheemap" <Sheemap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PANTSBUILD
Date: Wed, 19 Jun 2024 02:07:40 +0000
Message-ID: <294330.c2177388213@nixpkgs.nixlore.dev>
In-Reply-To: <294330@nixpkgs.nixlore.dev>
References: <294330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294330#issuecomment-2177388213
X-GitHub-Login: Sheemap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a _lot_ of trial and error, I was able to get a version with `scie-pants` working. I'm not confident enough to signup to maintain this in the official nixpkgs repo, but if any of you want to copy this package for local install, or maintain it yourself in nixpkgs, be my guest.

The trick is the binary needs to be run in a fhs compatible environment, which nix doesnt natively do. I created a package that just downloads the release from the scie-pants repo, and wraps it in a fhs env, and sets up some environment variables needed.

I was able to successfully execute `fix`, `check`, and `run` pants goals, it downloaded all dependencies as expected. Though you still may need to install your specific version of python, either in your env or dev shell. Pants wont download that for you.

Heres my source code
https://github.com/Sheemap/nixpkgs/blob/b89976504d17a0197bef5c1b41eaade080904588/pkgs/by-name/pa/pants/package.nix

You can build it by copying the source, and running `pkgs.callPackage ./path/to/package.nix {};`
