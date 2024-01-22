From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babashka: 1.3.186 -> 1.3.188, buildGraalNativeImage: remove NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION
Date: Mon, 22 Jan 2024 14:32:11 +0000
Message-ID: <282901.c1904127496@nixpkgs.nixlore.dev>
In-Reply-To: <282901@nixpkgs.nixlore.dev>
References: <282901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282901#issuecomment-1904127496
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the case for builds with `native-image`?  

Yes, this is the case for builds with `native-image`

> Can you try to build this PR on MacOS?

Will be built in OfBorg automatically, but I will review/build before merging.

> Which `NIX_*` variables do we need specifically?

At least `NIX_LD_FLAGS` and `NIX_COMPILE_FLAGS`, please take a look at issue https://github.com/oracle/graal/issues/7502.

But actually there are many more flags that needs to be passed, this is why we decided by simply using `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION` for now.

You can take a look at the derivation that we pass to the builder, and pretty much every flag with `NIX_*` need to be passed because they will ensure we are building correctly (for example, I know we pass an environment variable to ensure reproducibility by setting a seed for `random.h`, not sure the name of the environment variable right now).

> If it's only `NIX_LD_FLAGS` we can pass that along using `-ENIX_LD_FLAGS` in `nativeImageBuildArgs`.

So that is the point of the issue above, we need to have a pretty good understanding of everything we need to pass to the builder environment to make sure that we are not missing anything.

---

BTW, why is `babashka` failing now that they're explicitly passing the environment variables to the builder? Does the builder fail when we set `NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION` and use the `-E` flag? Can you post the error that we get?
