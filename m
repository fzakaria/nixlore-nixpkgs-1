From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 23 Sep 2024 04:15:41 +0000
Message-ID: <339197.rc1770755669@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1770521929@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1770521929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1770755669
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,96 @@
> [...]
> +          which
> +        ]
> +      } \
> +      --set JAVA_HOME ${openjdk.home}
>    '';
>  
> +  # TODO: Set NXF_HOME=$TMPDIR or similar.
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Yes, I also wondered whether this package justifies adapting `versionCheckHook`. This is beyond my exptertise.

I have added & used `testers.testVersion` again.
