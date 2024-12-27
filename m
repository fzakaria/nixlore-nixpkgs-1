From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages: doc containers still not appearing in binary cache
Date: Fri, 27 Dec 2024 15:05:03 +0000
Message-ID: <367072.c2563783197@nixpkgs.nixlore.dev>
In-Reply-To: <367072@nixpkgs.nixlore.dev>
References: <367072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367072#issuecomment-2563783197
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are these packages not contained in the combined packages?

No, the texdoc packages add some 4GB, they are excluded by default.

> We really do want to avoid Hydra jobs for each individual texlive package.

I see. In that case, should we add a `texliveFullDocs` package for the sole purpose of building the texdoc containers? Paired up with the way overdue update that enables `.overrideAttrs { withDocs = true; }` and allows us to deprecate `texlive.combine`.
