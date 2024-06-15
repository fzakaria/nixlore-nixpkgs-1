From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Sat, 15 Jun 2024 17:29:21 +0000
Message-ID: <319087.rc1641316376@nixpkgs.nixlore.dev>
In-Reply-To: <319087.rc1635214585@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.rc1635214585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1641316376
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>    installCheckPhase = ''
>      runHook preInstallCheck
>      echo checking if 'git --version' mentions ${finalAttrs.version}
> -    $out/bin/git --version | grep ${finalAttrs.version}
> +    env --ignore-environment $out/bin/git --version | grep --silent "${finalAttrs.version}"

This is specifically to avoid variables like `PYTHONPATH`, to guard against build artifacts one could `pushd "$(mktemp -d)"`
