From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Mon, 16 Jun 2025 08:07:21 +0000
Message-ID: <416733.rc2149305529@nixpkgs.nixlore.dev>
In-Reply-To: <416733.rc2148317979@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.rc2148317979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2149305529
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "PHP extension allowing native interaction with systemd and its journal";
> +    homepage = "https://github.com/systemd/php-systemd";
> +    license = lib.licenses.mit;
> +    teams = [ lib.teams.php ];
> +  };

test passed for php (currently php84 afaik): https://github.com/NixOS/nixpkgs/pull/416733/checks?check_run_id=44152901583

i have successfully run the test for other versions aswell:

```sh
for PKG in php php81 php82 php83 php84; do
    nix-build "." -A "$PKG.extensions.systemd.tests.smokeTest"
done
```
