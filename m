From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix building
Date: Sun, 19 Nov 2023 23:06:03 +0000
Message-ID: <268598.rc1398513847@nixpkgs.nixlore.dev>
In-Reply-To: <268598.patch.8bdeef4f813c@nixpkgs.nixlore.dev>
References: <268598@nixpkgs.nixlore.dev> <268598.patch.8bdeef4f813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268598#discussion_r1398513847
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
> @@ -17,20 +17,32 @@
>    };
>    acousticbrainz.propagatedBuildInputs = [ python3Packages.requests ];
>    albumtypes = { };
> -  aura.propagatedBuildInputs = with python3Packages; [ flask pillow ];
> -  badfiles.wrapperBins = [ mp3val flac ];
> +  aura = {
> +    propagatedBuildInputs = with python3Packages; [ flask pillow ];
> +    testPaths = [ ];

I'm not overly fond of having to list every single plugin which doesn't have tests but the only other option I could see was to modify `disabledTestPaths` in `preDist` via a shell script (removing all files which don't exist), which seemed a bit nasty.
