From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 22 Jun 2024 07:47:01 +0000
Message-ID: <315139.rc1649595990@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1649588039@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1649588039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1649595990
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      "AudioVideo"
> +      "Audio"
> +      "Player"
> +      "Music"
> +    ];
> +  };
> +
> +  meta = with lib; {

Thanks for pointing to this issue. As I said earlier, I do understand and do agree that using `with` at a high level is clearly misleading and makes the code much harder to read, even more when multiple `with` are used.

However, here I can only agree with SuperSandro and eclairevoyant:

> The problem is not when with is used in meta where it is very local and only covering a few lines. I am completely against changing those treewide.

> The nix.dev antipatterns guide warns against using with at the top of a Nix file - a reasonable suggestion, but does not mention anything about using with in the very predictable/standardised spot of only in meta.

I believe the `with` usages on `meta` attributes are legit since they save a few keystrokes while keeping the code readable, even for beginners. IMO this should not be changed.
