From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sat, 24 Feb 2024 14:27:31 +0000
Message-ID: <290766.rc1501561844@nixpkgs.nixlore.dev>
In-Reply-To: <290766.rc1501462397@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.rc1501462397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501561844
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/seachicken/gh-poi/releases/tag/${src.rev}";
> +    description = "GitHub CLI extension to safely clean up your local branches";
> +    homepage = "https://github.com/seachicken/gh-poi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aspulse ];

`gh poi` is kind of "alias" for `gh-poi`, so it can be called directly as well.
What about other gh extensions:
```sh
$ find . -name "gh-*"
./pkgs/tools/misc/gh-dash
./pkgs/tools/misc/gh-eco
./pkgs/tools/misc/gh-markdown-preview
./pkgs/tools/misc/gh-ost
./pkgs/tools/misc/gh-cal
./pkgs/tools/misc/gh-actions-cache
./pkgs/by-name/gh/gh-screensaver
$ find . -name "gh-*" | xargs -I {} sh -c "grep mainProgram {}/*.nix"
    mainProgram = "gh-dash";
    mainProgram = "gh-eco";
    mainProgram = "gh-markdown-preview";
    mainProgram = "gh-ost";
    mainProgram = "gh-cal";
    mainProgram = "gh-actions-cache";
    mainProgram = "gh-screensaver";
```
