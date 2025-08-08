From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix transitive weak-deps resolving
Date: Fri, 08 Aug 2025 00:32:25 +0000
Message-ID: <278602.c3166219557@nixpkgs.nixlore.dev>
In-Reply-To: <278602@nixpkgs.nixlore.dev>
References: <278602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278602#issuecomment-3166219557
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LEXUGE -- yes, you're right, and this has seemingly become even more of a problem as time has gone on. This has kept me from updating the Julia registry to the latest, because even loading `Plots` by itself seems to produce incompatible transitive weak deps.

I've been thinking that what we need to do here is actually not enable any weak deps by default, but allow the user to specify any that they want.
