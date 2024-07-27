From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `meta.homepage` endswith a trailling `/`?
Date: Sat, 27 Jul 2024 16:45:33 +0000
Message-ID: <330032.c2254197043@nixpkgs.nixlore.dev>
In-Reply-To: <330032@nixpkgs.nixlore.dev>
References: <330032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330032#issuecomment-2254197043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I consider `https://example.com/` canonical for root paths, and my understanding is that the WHATWG URL Standard concurs (`new URL("https://example.com").href === "https://example.com/"`, `.origin === "https://example.com"`, `.pathname === "/"`, the results are the same for `"https://example.com/"`). Plus it just makes sense, since it results in `GET /`.

But yes, other than that they’re absolutely not equivalent, so it doesn’t make sense to have a general rule. We could do a tree‐wide sweep to resolve 301 redirects or pick one arbitrarily when both are valid and return the exact same content, but I’m unconvinced it’s worth it.
