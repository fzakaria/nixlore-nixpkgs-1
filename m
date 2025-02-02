From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Sun, 02 Feb 2025 23:55:17 +0000
Message-ID: <378111.rc1938622530@nixpkgs.nixlore.dev>
In-Reply-To: <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938622530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  checkFlags =
> +    [
> +      # need dbus-daemon
> +      "--skip=config::base::tests::test_multiple_secrets"
> +      "--skip=config::base::tests::test_secret_management"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

Try allowing local networking for Darwin
