From: "K4rlosReyes" <K4rlosReyes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312package.metaflow: init at 2.13.9
Date: Thu, 13 Feb 2025 05:58:50 +0000
Message-ID: <380873.rc1953859929@nixpkgs.nixlore.dev>
In-Reply-To: <380873.rc1953791835@nixpkgs.nixlore.dev>
References: <380873@nixpkgs.nixlore.dev> <380873.rc1953791835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380873#discussion_r1953859929
X-GitHub-Login: K4rlosReyes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metaflow/default.nix b/pkgs/development/python-modules/metaflow/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    MergeArtifactsIncludeTest,ProjectBranchTest,BasicParallelTest,LineageTest,\
> +    CardTimeoutTest,TagCatchTest,BasicTagTest,LargeArtifactTest,DetectSegFaultTest,\
> +    CardErrorTest,ResumeStartStepTest,CardDecoratorBasicTest,CardWithRefreshTest,\
> +    DynamicParameterTest,WideForeachTest,ResumeForeachJoinTest,RunIdFileTest,\
> +    CardResumeTest,SecretsDecoratorTest
> +    cd ../../
> +    CARD_GRAPHS="small-foreach,small-parallel,nested-branches,single-linear-step,simple-foreach"
> +    cd test/core && ${python.interpreter} run_tests.py --num-parallel 8 --contexts python3-all-local-cards-realtime --graphs $CARD_GRAPHS && cd ../../

`--contexts dev-local` also takes a while to test, I'll use only a small subset of tests then, although all of them passed correctly.
