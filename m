From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: init at 5.1.3
Date: Sat, 23 Mar 2024 09:34:42 +0000
Message-ID: <298198.rc1536603582@nixpkgs.nixlore.dev>
In-Reply-To: <298198.patch.0eb24887c80c@nixpkgs.nixlore.dev>
References: <298198@nixpkgs.nixlore.dev> <298198.patch.0eb24887c80c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298198#discussion_r1536603582
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    rtoml
> +    tqdm
> +
> +    # avconv is a potential alternative
> +    ffmpeg
> +    # This could also be manimgl, but that is not (yet) packaged
> +    manim
> +  ] ++ (if ! withGui then [ ipython ] else [ ]);

Change this to `lib.lists.optional withGui ipython;`. This use-case is already covered in lib
