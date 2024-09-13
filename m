From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 13 Sep 2024 08:51:02 +0000
Message-ID: <339197.rc1758461967@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1746476920@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1746476920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1758461967
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> +    install -Dm755 build/releases/nextflow-${version}-dist $out/bin/nextflow
>  
>      runHook postInstall
>    '';
>  
>    postFixup = ''
>      wrapProgram $out/bin/nextflow \
>        --prefix PATH : ${lib.makeBinPath nativeBuildInputs} \

Sort of related: I've been cleaning up `error: makeWrapper/makeShellWrapper must be in nativeBuildInputs` in cross-compilation scenarios, and while `makeWrapper` is correctly placed in `nativeBuildInputs` here, using `lib.makeBinPath` on it causes the error to appear in builds of reverse dependencies (in this case `nf-test`). I think it would make sense to keep only `makeWrapper` inside the actual `nativeBuildInputs` attribute and move the rest (or at least the ones that are necessary) to be just passed directly to `lib.makeBinPath`. Currently still running a build without your PR, but with this change.
`nf-test` needs a similar fix itself as well.
