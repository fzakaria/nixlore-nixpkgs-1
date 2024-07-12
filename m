From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 12 Jul 2024 12:14:23 +0000
Message-ID: <272380.rc1675760149@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1675760149
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,203 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper "$out/path/to/jextract/bin/jextract" "$out/bin/jextract"
> +  '';
> +}
> +```

This is the first and only complete-looking example anyone attempting to use gradle will see and use as a reference.

It does a bunch of non-standard stuff on the one hand (llvm home?) and yet doesn't do many things I'd consider common (mitmCache, passthru.updateDeps, gradleBuildTask, makeWrapper to wrap a jar).

I think it'd be better to have a rather complete example of all the things you may need to do first and foremost and leave the uncommon event of a package with no dependencies for an advanced example (or just a comment really).

You might be surprised but after not having worked with this PR for a week or so and attempting to use the docs as a guide, this has proven to be a rather significant roadblock.
