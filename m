From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Tue, 30 Jan 2024 06:30:05 +0000
Message-ID: <284812.rc1470651664@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470108017@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470108017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470651664
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nist-feed/package.nix b/pkgs/by-name/ni/nist-feed/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --replace "/usr/local/bin/nist-feed" $out/bin/nist-feed
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 nist-feed -D $out/bin/nist-feed
> +    wrapProgram "$out/bin/nist-feed" \
> +      --prefix PATH : "$out/bin:${lib.makeBinPath [ jq killall libnotify ]}"

@h7x4 systemd popped me with unavailability of `curl` and `pkill` therefore I aligned with that solution, Though I have to test in case it works with wrapping them with the program
