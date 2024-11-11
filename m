From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request:mergiraf
Date: Mon, 11 Nov 2024 02:40:24 +0000
Message-ID: <354822.c2467121278@nixpkgs.nixlore.dev>
In-Reply-To: <354822@nixpkgs.nixlore.dev>
References: <354822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354822#issuecomment-2467121278
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, did you copy the `Cargo.lock` file into the directory as recommended?

As far as I understand, that should not be necessary because it is part of the source-tree? See https://codeberg.org/mergiraf/mergiraf/src/branch/main/Cargo.lock.

The hashes are correct I think, I got them through compiling with an empty hash first and replacing it with what Nix output in the error message.

I don't think the hashes are the problem, it is `cargo` that fails because it wants to update the lockfile upon invocation but is not allowed to due to `--frozen`. I am only familiar with Rust, not so much with Nix so I don't know what `buildRustPackage` does to mess with the lockfile so that `cargo` is no longer happy?
