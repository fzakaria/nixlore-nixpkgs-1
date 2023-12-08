From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 01:29:44 +0000
Message-ID: <272774.rc1419834629@nixpkgs.nixlore.dev>
In-Reply-To: <272774.rc1419817215@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev> <272774.rc1419817215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#discussion_r1419834629
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -2,20 +2,25 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  src =
> +    if builtins.elem stdenv.hostPlatform.system lib.platforms.linux
> +    then passthru.sources.linux
> +    else passthru.sources.darwin;

Thanks for the review! In response to both this and [your other corresponding suggestion about `passthru.sources`](https://github.com/NixOS/nixpkgs/pull/272774#discussion_r1419816864):

Your suggestions makes sense and is what I was thinking at first, but `meta.platforms` is set to `lib.platforms.linux ++ lib.platforms.darwin` which includes a _lot_ more than just the one linux and two darwin platforms.  So I see a couple options:

1. `passthru.sources` should stay broad like I have it to match `meta.platforms`
2. `meta.platforms` should also be constrained to just these three platforms.
3. Go with your suggestions and don't touch `meta.platforms`. Seems inconsistent/odd, but if that's the right way to do it I'm fine with it :shrug: 

What do you prefer?
