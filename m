From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sun, 03 Dec 2023 03:26:59 +0000
Message-ID: <270950.rc1412919398@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839479@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1412919398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    substituteInPlace Makefile --replace "git rev-parse --short HEAD" "echo nix"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mkbootimage -t $out/bin
> +    runHook postInstall
> +  '';

Decide between you and @quantenzitrone what is the unwritten rule about nitpicking:

> I think you shouldn't enforce any formatting rules (except for incredibly hideous formatting) until RFC 166 gets accepted (and thus doesn't get any more changes without a new RFC). At the current stage of RFC 166, there is still a lot of discussion on specific formatting rules.

-  https://github.com/NixOS/nixpkgs/pull/267244#issuecomment-1836199851

P.S.: no rule about _incredibly hideous formatting_ was provided, however an example was given:

https://github.com/NixOS/nixpkgs/pull/267244#issuecomment-1836514363

IMnsHO the current code does not look so hideous in comparison...
