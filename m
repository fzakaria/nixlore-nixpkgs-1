From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: disable pthread_setaffinity_np test
Date: Sat, 08 Feb 2025 20:25:10 +0000
Message-ID: <380253.rc1947942104@nixpkgs.nixlore.dev>
In-Reply-To: <380253.rc1947938557@nixpkgs.nixlore.dev>
References: <380253@nixpkgs.nixlore.dev> <380253.rc1947938557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380253#discussion_r1947942104
X-GitHub-Login: Pleune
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

I think it is okay to only remove the fail_unless. The postPatch is cleaner not needing a .path to maintain or something like that. And The rest of the test still works in the same way that pulseaudio running inside LXC would, which is fine but without the thread affinity set as expected.
