From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: remove unused deps
Date: Sat, 05 Apr 2025 11:28:06 +0000
Message-ID: <396283.c2780673191@nixpkgs.nixlore.dev>
In-Reply-To: <396283@nixpkgs.nixlore.dev>
References: <396283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396283#issuecomment-2780673191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks!
> > I wonder though, can this tool tell if we include a dependency so that the one eventually vendored in the package itself is not used? In this case, would the dependency be tagged as "unused"?
> > cc @LordGrimmauld
> 
> My tool **does yield false-positives**! Not all flagged dependencies are actually unused. Vendored blobs (copied instead of symlinked), runtime deps that are expected to be in the $PATH (e.g. capnp for pycapnp), or some edge cases in statical linking.
> 
> Please **ALWAYS** check against upstream code, and ideally check why the dependency was first included in nix. The packages probably build when removing the flagged deps, but it is not entirely guaranteed, care needs to be taken.

Understood, thanks for the clarification. In this case, `tinymist` seems to still build and run fine.
