From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 29 Jan 2024 20:07:25 +0000
Message-ID: <284812.rc1470143440@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470108017@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470108017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470143440
X-GitHub-Login: h7x4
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

I suppose that would be for `cp`, `mv`, `rm`, etc. I think coreutils is pretty much guaranteed (although I might be wrong), so maybe we could try removing `busybox`.
