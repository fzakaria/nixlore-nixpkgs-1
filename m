From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Mon, 17 Jun 2024 11:31:59 +0000
Message-ID: <317258.rc1642664565@nixpkgs.nixlore.dev>
In-Reply-To: <317258.rc1641934567@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.rc1641934567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1642664565
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ln -s ${angle2} third_party/externals/angle2
> +    ln -s ${dng_sdk} third_party/externals/dng_sdk
> +    ln -s ${piex} third_party/externals/piex
> +    ln -s ${sfntly} third_party/externals/sfntly
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure

I don't understand what you mean.

If you use `configurePhase` you have to additionally add the hooks. If you had used `postConfigure`, you save yourself from adding the hooks, and just add what you want to be executed. My point is to give you a shorter answer, such that you have less trouble/typing. I'm not saying what you proposed is wrong. The hooks are there. It works.

Your code is valid. Just there is an easier way to do that without having to overwrite the hooks.

This is not blocking your PR. I had 'resolved issue' myself. I'm informing you of a better way of doing something.
