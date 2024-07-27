From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sat, 27 Jul 2024 00:27:41 +0000
Message-ID: <324127.c2253674583@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2253674583
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it would be a simple matter of overriding `vips` with that flag, however it doesn't cut it. It seems that the `vips` in `buildInputs` doesn't get used at all. The `./node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42` appears in the `immich` derivation regardless if it's included or not. Its `ldd` output is very small, which makes me think this is the default library included in the `sharp` npm package, just `patchelf`-ed.

That should not be the case. There's no `patchelf`ing going on here.

If we're downloading binaries, this should also be tagged with the appropriate `sourceProvenance`.
