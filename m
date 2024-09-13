From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 13 Sep 2024 10:21:21 +0000
Message-ID: <339197.rc1758604310@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1746476920@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1746476920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1758604310
X-GitHub-Login: rollf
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

(See this [commit](https://github.com/NixOS/nixpkgs/pull/341532/commits/b2b275a4ca9711351879a5d6b2db9aebd9530366) for an implementation of the suggested approach)
