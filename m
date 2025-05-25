From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Sun, 25 May 2025 03:36:53 +0000
Message-ID: <410531.rc2106074351@nixpkgs.nixlore.dev>
In-Reply-To: <410531.patch.71d5f0f591c7@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev> <410531.patch.71d5f0f591c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#discussion_r2106074351
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
> @@ -1,22 +1,36 @@
> [...]
> +
> +      testScript = ''
> +        machine.wait_for_unit("prowlarr.service")
> +        machine.wait_for_open_port(9696)
> +        response = machine.succeed("curl --fail http://localhost:9696/")
> +        assert '<title>Prowlarr</title>' in response, "Login page didn't load successfully"
> +        machine.succeed("[ -d ${dataDir} ]")
> +        # Check that we're using a bind mount when using a non-default dataDir

IMO this is an implementation detail, not worth testing. I'll approve the PR because this is somewhat nitpicky.
