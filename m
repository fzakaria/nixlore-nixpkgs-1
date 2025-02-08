From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: disable pthread_setaffinity_np test
Date: Sat, 08 Feb 2025 19:59:47 +0000
Message-ID: <380253.rc1947938557@nixpkgs.nixlore.dev>
In-Reply-To: <380253.patch.18f8faa9a749@nixpkgs.nixlore.dev>
References: <380253@nixpkgs.nixlore.dev> <380253.patch.18f8faa9a749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380253#discussion_r1947938557
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -95,6 +95,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    # Fails in LXC containers where not all cores are enabled, where this setaffinity call will return EINVAL
> +    sed -i "/fail_unless(pthread_setaffinity_np/d" src/tests/once-test.c

Is it fine for the test to carry on, or would it be better to just skip the test case?
