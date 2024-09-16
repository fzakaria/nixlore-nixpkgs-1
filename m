From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 16 Sep 2024 14:02:10 +0000
Message-ID: <339197.rc1761227017@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1761227017
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,105 @@
> [...]
> +      --set JAVA_HOME ${openjdk.home}
>    '';
>  
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = nextflow;
> +      command = "HOME=$TMPDIR nextflow -version";
> +    };

Could you switch to `versionCheckHook`? https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
