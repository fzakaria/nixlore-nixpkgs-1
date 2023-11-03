From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MuJoCo Python bindings
Date: Fri, 03 Nov 2023 12:11:35 +0000
Message-ID: <262698.c1792329391@nixpkgs.nixlore.dev>
In-Reply-To: <262698@nixpkgs.nixlore.dev>
References: <262698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262698#issuecomment-1792329391
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packaging notes:
- mujoco's CMake scripts fetches deps because of pinned releases. Some downstream deps also do this. Some system-wide deps can be used, but not all (see above linked issue). Multiple APIs are used to check/fetch deps. Currently, these issues are patched in a fork.
-  Deps for Python bindings are all checked via the project's `findorfetch` script, which we can trivially patch. Ideally, the whole project should use the `findorfetch` API.
- PyPi tarball is impurely built/published and copies non-patched CMake files from project root, so these too must be patched. Solution: overwrite these files; merge Nix expressions in order to share patched project root.
