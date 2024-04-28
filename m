From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 11:02:57 +0000
Message-ID: <307371.rc1582085454@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582000824@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582000824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582085454
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> -      --replace '=''${prefix}//' '=/' \
> -      --replace '=''${exec_prefix}//' '=/'
> +    substituteInPlace "$out"/lib/pkgconfig/miniz.pc \
> +      --replace-fail '=''${prefix}//' '=/' \
> +      --replace-fail '=''${exec_prefix}//' '=/'
>    '';
>  
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

> "Keeping next" is not relevant. This is not an imperative language, the order of attributes does not matter.

It matters to readability, even if it does not matter in terms of language semantics.
In short, `updateScript` acts on `src` and `version`, so I find it helpful to have them together, both here and in more-complex cases (like when specifying a branch for `gitUnstableUpdater` etc.)

Moreover, I don't think it's reasonable to _demand_ compliance with that style, when even the source you link isn't a RFC (or other project-wide reference) and acknowledges
> This is nothing but a personal preference

Pushing your personal preferences in code reviews is just really exhausting for the recipient, in my experience; that's a large part of what happened with Sandro IMO
