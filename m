From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:15:30 +0000
Message-ID: <394041.rc2019129291@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019120958@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019120958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019129291
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgrest.nix b/nixos/tests/postgrest.nix
> @@ -0,0 +1,86 @@
> [...]
> +          machine.wait_for_unit('postgrest.service')
> +          machine.wait_until_succeeds("curl --fail -s http://localhost:3001/ready", timeout=5)
> +
> +      with subtest("anonymous access"):
> +          wait_for_postgrest()
> +          machine.succeed(
> +            "curl --fail-with-body --no-progress-meter --unix-socket /run/postgrest/postgrest.sock http://localhost",
> +            timeout=2

So this test is supposed to test the NixOS module, not PostgREST itself. If we want to test PostgREST behavior here, the feedback cycle will be much too slow.

But maybe I misunderstand what exactly you'd like to test here.

For this test, the ready endpoint is just a tool to help waiting for the server to be available. Otherwise the next check on the root endpoint might end up with an error.
