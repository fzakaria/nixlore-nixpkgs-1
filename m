From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Sun, 09 Jun 2024 15:09:13 +0000
Message-ID: <315616.rc1632320846@nixpkgs.nixlore.dev>
In-Reply-To: <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.patch.0aa9043370cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1632320846
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,41 @@ $ cd path/to/nixpkgs
> [...]
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
>  
> -Prefer `passthru.tests` for tests that are introduced in nixpkgs because:
> +    echo checking if 'git --version' mentions ${finalAttrs.version}
> +    $out/bin/git --version | grep ${finalAttrs.version}

It'd be great if this could simply be a hook which would be configured using a similar interface as the tester.
