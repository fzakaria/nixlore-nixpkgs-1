From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gg
Date: Tue, 17 Sep 2024 10:27:09 +0000
Message-ID: <299856.c2355232154@nixpkgs.nixlore.dev>
In-Reply-To: <299856@nixpkgs.nixlore.dev>
References: <299856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299856#issuecomment-2355232154
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcollie done: https://github.com/scoiatael/dotfiles/blob/0963b3428506092ad9a6c1725eb87d136f0fca98/packages/gg/default.nix

notes:
- custom npm package-lock is no longer needed (upstream works fine), so the build should now work even on linux / x64 darwin,
- there is still an issue with upstream Cargo.{toml,lock} - for some reason cargo tries to download new deps during build process. I suspect this is caused by tauri enabling certain features, which add extra dependencies during build and/or `jj` using custom [build](https://github.com/martinvonz/jj/blob/v0.21.0/cli/build.rs). But I don't know Rust build process enough to suggest a solution other than declaring these extra dependencies outright in Cargo.toml and regenerating lockfile to reflect that.
- I'm no longer using `jj` daily so not a good fit for maintaining that ;)
