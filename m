From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goModules using go workspaces with Go >= 1.22
Date: Tue, 26 Mar 2024 10:05:25 +0000
Message-ID: <299096.c2020009550@nixpkgs.nixlore.dev>
In-Reply-To: <299096@nixpkgs.nixlore.dev>
References: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096#issuecomment-2020009550
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> proxyVendor (option 2) results in a much larger goModules package, ~100MiB vs 500MiB. Unsure as to exactly why.

If the number of affected packages is low, I'd say this could be a good solution, as it doesn't require changes to the builder. The size difference is interesting, I'd expect it to be smaller with `proxyVendor`. From my experience, using `proxyVendor` is faster in most cases (but I never checked size).
