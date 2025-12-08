From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evalModules: Imports dont work in types.submodule
Date: Mon, 08 Dec 2025 10:45:49 +0000
Message-ID: <377575.c3626266366@nixpkgs.nixlore.dev>
In-Reply-To: <377575@nixpkgs.nixlore.dev>
References: <377575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377575#issuecomment-3626266366
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, [this](https://github.com/hercules-ci/flake-parts/issues/326) could be another instance of this problem.

If we make `deferredModule` return the function syntax for modules, then that could make this "just work" in some more cases.
It does go slightly against some users' desire to poke around in individual modules, but they'll just have to call them, and `{ }` could suffice.
