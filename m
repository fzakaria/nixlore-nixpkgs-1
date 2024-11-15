From: "andreaskrath" <andreaskrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.0.8
Date: Fri, 15 Nov 2024 16:21:48 +0000
Message-ID: <354565.c2479346612@nixpkgs.nixlore.dev>
In-Reply-To: <354565@nixpkgs.nixlore.dev>
References: <354565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354565#issuecomment-2479346612
X-GitHub-Login: andreaskrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing the PR.
I have tried to the best of my ability to package this, but I cannot get it to work.

From my understanding as of tauri v2, tauri is affected by a bug in cargo in relation to weak dependencies (I do not think this is unique to neohtop, rather this affects all tauri v2 projects).

This means that `hyper-tls` cannot be found in the vendored dependencies (because it is an optional dependency) and is therefore not added correctly.

The fix to this is to copy what has been done with [surrealist](https://github.com/NixOS/nixpkgs/blob/4f589591492b3c38988b2b9f1787d4787de4fddd/pkgs/by-name/su/surrealist/package.nix#L69), which involves patching `Cargo.toml` and `Cargo.lock` to correctly include the `hyper-tls` dependency. But I cannot get this approach to work, and I cannot be bothered wasting more of my time trying to get this to work.
