From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:09:05 +0000
Message-ID: <394041.rc2019120958@nixpkgs.nixlore.dev>
In-Reply-To: <394041.patch.064432a51969@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.patch.064432a51969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019120958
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

How about adding a test for all the [admin server endpoints](https://docs.postgrest.org/en/stable/references/admin_server.html#metrics). This way we get an error here if those are broken on postgREST (which might happen https://github.com/PostgREST/postgrest/issues/3956).
