From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: fix build with goolm, enable checks & version test
Date: Tue, 05 Nov 2024 12:33:17 +0000
Message-ID: <353730.rc1829275436@nixpkgs.nixlore.dev>
In-Reply-To: <353730.rc1829090858@nixpkgs.nixlore.dev>
References: <353730@nixpkgs.nixlore.dev> <353730.rc1829090858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353730#discussion_r1829275436
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -32,16 +35,30 @@ buildGoModule rec {
> [...]
> +  preCheck = ''
> +    # Needed by the tests to be able to find libstdc++
> +    export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = mautrix-signal;
> +  };

Oh, that is nice! I'll change it, thanks!
