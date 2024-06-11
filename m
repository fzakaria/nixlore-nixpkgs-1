From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Tue, 11 Jun 2024 17:00:30 +0000
Message-ID: <319087.rc1635214585@nixpkgs.nixlore.dev>
In-Reply-To: <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1635214585
X-GitHub-Login: abathur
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

Is this change solving for a specific failure mode in the example, or is it just demonstrating one way to guard against state inside the build environment in order to make a general point about the fact that tests run during the build may be sensitive to temporary state that won't exist after the build completes?

If it's the former, I think it might be better to just lay the cards down here and show the problem we'd have without this workaround (because it will provide a better illustration of the underlying risk of these tests depending on the state inside the sandbox) and also show the fix?

If this just demonstrates how to guard against state without an acute need, I think it's still worth explaining why a "clean" environment is important (and perhaps noting that this only guards against environment variables which are only one kind of state present in  the sandbox).
