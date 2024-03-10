From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 10 Mar 2024 19:02:23 +0000
Message-ID: <277814.rc1518962549@nixpkgs.nixlore.dev>
In-Reply-To: <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.patch.d5294127e999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1518962549
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  inherit version;
> +
> +  srcs = [
> +    src
> +    commonLibsSrc
> +    commonUtilsSrc
> +  ];
> +  sourceRoot = src.name;

This is an interesting pattern I never seen before. Could you explain a bit how it works? in a comment please. What's not clear to me, is how upstream's qmake scripts find the sources from the shell variable `$srcs`...

Also, I think you don't need the `let in` block, and you can put all the srcs in the list right at it. But that's a styling recommendation.
