From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 20:31:46 +0000
Message-ID: <356468.rc1850945657@nixpkgs.nixlore.dev>
In-Reply-To: <356468.rc1850915429@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.rc1850915429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850945657
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -53,22 +56,55 @@ python3.pkgs.buildPythonApplication {
> [...]
> +          cd pkgs/by-name/ni/nixos-rebuild-ng/src || true
> +        '';
> +      };
> +      tests.ci =
> +        runCommand "${pname}-ci"
> +          {
> +            nativeBuildInputs = [
> +              nixos-rebuild-ng # to trigger build

Ok, I will remove it. I mostly added to make it easier to test locally (e.g.: I can run both the tests and CI with one command), but I can always run them separately and OfBorg will run the build automatically anyway so it doesn't make much difference.
