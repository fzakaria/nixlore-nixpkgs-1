From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Tue, 12 Mar 2024 15:39:35 +0000
Message-ID: <295040.c1991953992@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1991953992
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, that setting env variables is what's mostly missing rn and that could be fixed.

Though then there is still the issue that bash is bad in handling structured data, so that's a bit harder to fix without replacing bash as the default builder. We could pass json files around to fix that as well.

For me, the creme de la creme of this endeavour would be to create an abstraction in the nix language of a `build step` that can be rendered into either a build phase or a derivation. That will allow to phase split on demand. While this is probably an orthogonal issue, it seems to have an impact on how we think about phases and how much of an interface they need.
