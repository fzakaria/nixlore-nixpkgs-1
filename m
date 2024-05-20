From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 18:33:25 +0000
Message-ID: <294504.c2120988772@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120988772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Make libpq a separate package, which is built independently. Requires rebuilding latest postgres twice - once the full package and once only libpq. This (building twice) was heavily argued against in the related issues. This could possibly be extended to have a single "postgresql client" package, which includes psql and other client binaries and libpq.
> 
> Fwiw, there's a `bin` meson target which builds all the client binaries + libpq from what I can tell.

Yes, there is. But unfortunately it's impossible to install this target. Once you run meson/ninja install, this then builds all the missing files for the full server. You can run it with `--only-changed` or so, but then it errors out, because some of those files it expects have not been built, yet.
