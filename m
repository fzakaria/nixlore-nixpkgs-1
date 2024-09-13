From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 13 Sep 2024 10:43:19 +0000
Message-ID: <339197.rc1758637862@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1746476920@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1746476920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1758637862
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

@SFrijters I adapted the code as you suggested and sucessfully run `nix build -L path:.#nextflow.tests.hello`. I have updated this PR now.
