From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 05:48:57 +0000
Message-ID: <403862.rc2072870963@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072626252@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072626252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072870963
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    (lib.cmakeBool "SOBJECTIZER_BUILD_SHARED" withShared)
> +    (lib.cmakeBool "BUILD_EXAMPLES" buildExamples)
> +    (lib.cmakeBool "BUILD_TESTS" buildTests)
> +    (lib.cmakeBool "BUILD_ALL" buildAll)
> +  ];
> +
> +  doCheck = buildTests || buildAll;
> +

> Sadly, this won't run automatically when building the package, so you'll need to run this command every time you update this package.

I see this like disadvantage. I'm fine with running tests only on changes.
IMHO, how it does now it's ok, clearly and understandably.

What I want is to _use_ this package. What I don't want is _unnecessary_ complication and __unnecessary_ debugging nix magic.

FYI: I currently use this package in my needs in initial version and this serve me good. I want to share this package with others but I don't want to go to adventure of "learning tricks" and co.

I liked your suggestions, thank you a lot!
- - -
If we done with this, please "Resolve conversation".

Thank you!
