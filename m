From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Sun, 22 Sep 2024 10:54:46 +0000
Message-ID: <339197.rc1770521929@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1770521929
X-GitHub-Login: doronbehar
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

> I don't see a mean to use the hook right now. Let me know what you think.

Yes so it seems.. I wonder whether this is maybe case is not that extreme, and we should support adding arbitrary arguments to the `env` command. For now, I'll leave it as it is, and we can go with `passthru.tests` on this one.
