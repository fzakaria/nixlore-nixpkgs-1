From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.postgrest (darwin)
Date: Mon, 07 Jul 2025 18:27:31 +0000
Message-ID: <422911.c3046151264@nixpkgs.nixlore.dev>
In-Reply-To: <422911@nixpkgs.nixlore.dev>
References: <422911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422911#issuecomment-3046151264
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #383165, we also make this change:

> The simplest solution for this is, to just use the host compiler for Setup.hs, as long as we can run the code it produces. With the canExecute check we only provide a single GHC whenever we're compiling "native cross".

I assume this means that `Setup.hs` is now built with static linking (?). Not sure whether that's related at all, because the seg fault also happens on release-25.05, where this change is certainly not applied. It's another data-point, though.
