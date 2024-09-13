From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 13 Sep 2024 04:24:24 +0000
Message-ID: <339197.rc1758157595@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1742675276@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1742675276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1758157595
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -46,9 +45,14 @@ stdenv.mkDerivation rec {
> [...]
> -      --set JAVA_HOME ${openjdk17.home}
> +      --set JAVA_HOME ${openjdk.home}
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = nextflow;
> +    command = "HOME=$TMPDIR nextflow -version";
> +  };

I have added a `hello` test by simply downloading the necessary pipeline upfront.
