From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Sat, 21 Nov 2026 17:55:58 +0000
Message-ID: <324614.rc4654167380@nixpkgs.nixlore.dev>
In-Reply-To: <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r4654167380
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -0,0 +1,186 @@
> [...]
> +If you were to use [`builtins.currentSystem`] for `buildPlatform`, you would instantiate different derivations depending where you invoked the evaluation.
> +This results in different store paths.
> +
> +> [!NOTE]
> +>
> +> This is expected, because building on a different platform is a materially different process that can not be brushed off as a mere [build impurity].
> +> Under (the default) [input addressing], this means that the derivation output store paths are always different, due to [`system`](https://nix.dev/manual/nix/latest/store/derivation/index.html#system) being included.
> +> Under [content addressing] ([experimental](https://nix.dev/manual/nix/latest/development/experimental-features#xp-feature-ca-derivations)), the derivation output store paths may coincide, making `buildPlatform`-invariance testable, and reducing storage needs. While content addressed build outputs do reduce the build load in general, it does not remove the requirement to actually build on the `buildPlatform`, as success on one platform need not imply success on another, and Nix is designed so that you can reproduce a build *as specified*.

Not sure I understand the last part, and particularly what does 'as specified' mean.
