From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.97 -> 0.98.2
Date: Mon, 29 Apr 2024 21:19:38 +0000
Message-ID: <307538.rc1583792831@nixpkgs.nixlore.dev>
In-Reply-To: <307538.rc1582544669@nixpkgs.nixlore.dev>
References: <307538@nixpkgs.nixlore.dev> <307538.rc1582544669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307538#discussion_r1583792831
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -45,13 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"
> -    runHook postInstallCheck
> -  '';
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +  };

Thanks for the explanation, @AndersonTorres, that's helpful!

Yet for some odd reason my 🧠 refuses to understand `passthru` (might be something to do with the wording that seems odd to me—not that it is, just that it makes it harder for me to grok it). Seems I need to revisit and re-read the [available documentation](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-stdenv-passthru)…
