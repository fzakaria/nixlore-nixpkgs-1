From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Sat, 15 Mar 2025 00:29:30 +0000
Message-ID: <388834.c2726057490@nixpkgs.nixlore.dev>
In-Reply-To: <388834@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#issuecomment-2726057490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thoughts - no action required. Can revisit and/or revert this change if needed in the future.

I find setting `config` rather intriguing actually. We don't currently have a way to do `apply` on two or more options simultaneously, (e.g. where final value a' depends on merged defs for a and b, and b' also depends on a and b) and I know this has prevented some changes and/or compatibility logic from being implemented.

I'd be surprised if setting `config` works, and it wouldn't be a _great_ solution for this problem, at least not by itself.
We'll need to at least make `specialArgs` a function taking module arguments, and the unadulterated `config` would have to be separate from the `config` that's defined by `specialArgs`.
This would make `specialArgs` in `extendModules` an _extension function_. That's fun.
Also need to consider whether such a feature should interact with "out of band" info propagation, i.e. the thing that would allow `submodule` (`evalModules`) to be split into a separate `types.record` and `types.fix` function without losing access to `options` etc - the "out of band" info.
