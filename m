From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 11:46:15 +0000
Message-ID: <271071.rc1421735081@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1421732795@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1421732795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421735081
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -233,7 +232,7 @@ in runCommandLocal name {
>      '';
>      inherit args fhsenv;
>    };
> -} ''
> +}) ''
>    mkdir -p $out/bin
>    ln -s ${bin} $out/bin/${pname}

No. We can get rid of it right now. If you're explicitly passing a `name` with a version in it, you will get an executable with exactly that name; that's how it should work.

If you've got pname and version, you should simply pass those and you will get "correct" behaviour.

We should not add code for potential wrong usages that violates the principle of least surprise. It's conceivable for example that an intended package name may look like a version or that a user might want the executable to be versioned. Those use-cases should not be forbidden because someone might perhaps use it wrong.
