From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: fix build with goolm, enable checks & version test
Date: Tue, 05 Nov 2024 10:23:54 +0000
Message-ID: <353730.rc1829099960@nixpkgs.nixlore.dev>
In-Reply-To: <353730.rc1829090858@nixpkgs.nixlore.dev>
References: <353730@nixpkgs.nixlore.dev> <353730.rc1829090858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353730#discussion_r1829099960
X-GitHub-Login: niklaskorz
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

`versionCheckProgram` can actually be omitted as it defaults to `${placeholder "out"}/bin/${pname}`
