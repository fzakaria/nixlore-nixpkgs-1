From: "CPlusPatch" <CPlusPatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Tue, 17 Jun 2025 19:46:54 +0000
Message-ID: <414837.c2981640563@nixpkgs.nixlore.dev>
In-Reply-To: <414837@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#issuecomment-2981640563
X-GitHub-Login: CPlusPatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, after fixing this the installation fails with another error:

```
error: bun is unable to write files to tempdir: AccessDenied
```

If it helps, the error persists after adding `chmod 777 "$bun_tmp_dir" "$bun_cache_dir" "$HOME/.bun"` (for testing purposes) to the build script.

I've exported the full nix log at https://pastebin.com/Ny5Pk0d5, the project is https://github.com/versia-pub/server/tree/refactor/packages but I haven't committed the port to this PR yet so I've pasted my modified `nix/package.nix` at https://pastebin.com/pyDU29Bt.
