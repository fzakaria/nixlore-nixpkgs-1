From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 29 Jul 2024 08:38:41 +0000
Message-ID: <318226.c2255339510@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2255339510
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > looks wrong to me. cmake nor pkg-config should be in propogatedBuildInputs. and i don't feel like they should be propogated at all. do include files propogate a c compiler?
> 
> Very implicit, but it could be to propagate the cmake and pkg-config hooks... (we do something like that with cuda which I'm very sorry about). What's wrong is that there's no comment above propagatedBuildInputs. We should inspect the git-blame to find out why it's there
> 
> > extra-cmake-modules is in nativeBuildInputs from what i've seen,
> 
> We could also put ecm in buildInputs and cmake/pkg-config in propagatedNativeBuildInputs or maybe depsBuildBuildPropagated to the exact same effect (I always forget if there are any constants added to the offsets)
> 
> But I agree that propagating cmake/pkg-config from ECM is weird.

yeah, after writing a little [test code](https://gist.github.com/paparodeo/f40666a675cef4d7cae60c520b8a21ef) to see how propagated inputs of one package get mapped when adding it to the input of another I can't say that i am any less confused but I can at least put packages in the correct buckets to achieve the desired output.

so i guess that means that as long as ECM is in `nativeBuildInputs` if it is propagating cmake, that has to be in `propagatedBuildInputs`. still doesn't seem like it needs to propagate it -- looking at the hooks it seems like it is just a convenience to avoid needing to include both cmake and ECM. likely the same with pkg-config. which is basically what you already said, i believe.

the git blame  https://github.com/NixOS/nixpkgs/commit/252b36a28db1dd9036cfcbfbaa64b63e6ea5655a and https://github.com/NixOS/nixpkgs/pull/23239/commits/127bf18a350afa562cad3f8cb3b2f626edd23de0#diff-d6ab427e9da03c0f8d9663c67fe522712a04e32ef13859e23aada8693e77d674 are not very enlightening.

> One more thing, since we're bothering these dragons. How is `addEnvHooks "$targetOffset" $callback` any better than looping over `"${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"`?

from the cmake perspective -- using `addEnvHooks "$targetOffset" $callback` seems worse as it depends on what input bucket cmake is dumped in -- it is only equivalent to looping over `"${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"` when cmake is part of `nativeBuildInputs`

there are only 4 packages that use cmake in `buildInputs` rather than `nativeBuildInputs` so perhaps it doesn't matter much
