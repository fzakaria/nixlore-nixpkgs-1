From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:22:15 +0000
Message-ID: <394041.rc2019138169@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019120958@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019120958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019138169
X-GitHub-Login: steve-chavez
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

> So this test is supposed to test the NixOS module, not PostgREST itself.

Right, on second thought there's no need to do this here.
