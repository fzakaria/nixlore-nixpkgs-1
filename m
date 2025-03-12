From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Wed, 12 Mar 2025 17:03:26 +0000
Message-ID: <389204.c2718548955@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2718548955
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be that only the variables starting with `CARGO_` are needed, and all the other ones were only introduced because the slicing was broken in many cases, and therefore the defaults were wrong and had to be overridden.

Since the slicing is fixed now, I'd assume they are not needed anymore.

It is also worth noting that none of these variables, except the `CARGO_` ones are mentioned in the cargo [configuration manual](https://doc.rust-lang.org/cargo/reference/config.html).

> I expect I can explain any of the variables

I'd be happy to get the explanation of why the other variables are needed, or even better would be a link to a build that fails because such variable isn't declared.
