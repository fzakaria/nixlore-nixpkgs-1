From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lzextras: 0.1.19 -> 0.2.1
Date: Thu, 20 Feb 2025 03:50:08 +0000
Message-ID: <383532.c2670396192@nixpkgs.nixlore.dev>
In-Reply-To: <383532@nixpkgs.nixlore.dev>
References: <383532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383532#issuecomment-2670396192
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures are because its pulling the old lze... It cant find the new lze.h in tests. The PR was made after so when lze update is merged these should work

`/nix/store/03w8ig2kvz5vfl55x0rk41rmkw8gwlna-luajit2.1-lze-0.7.11-1`

its on 0.8.0 now so, its definitely because of that

┃        > 10 successes / 0 failures / 2 errors / 0 pending : 0.025488 seconds
┃        >
┃        > Error → spec/lsp_spec.lua @ 12
┃        > lzextras.lsp
┃        > spec/lsp_spec.lua:14: attempt to index field 'h' (a nil value)
┃        >
┃        > stack traceback:
┃        >      spec/lsp_spec.lua:14: in function <spec/lsp_spec.lua:12>
┃        >
┃        >
┃        > Error → spec/merge_spec.lua @ 45
┃        > lzextras.merge can be triggered by trigger function
┃        > spec/merge_spec.lua:70: attempt to index field 'h' (a nil value)
┃        >
┃        > stack traceback:
┃        >      spec/merge_spec.lua:70: in function <spec/merge_spec.lua:45>
┃        >
┃        > E5113: Error while calling lua chunk: [NULL]
