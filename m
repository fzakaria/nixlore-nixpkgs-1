From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: improve developer experience
Date: Wed, 20 Nov 2024 20:07:26 +0000
Message-ID: <356468.rc1850915429@nixpkgs.nixlore.dev>
In-Reply-To: <356468.patch.c66e65cb2ea8@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev> <356468.patch.c66e65cb2ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468#discussion_r1850915429
X-GitHub-Login: Scrumplex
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

I am not sure if this is the right way to do this. I don't think I have ever seen something like this in Nixpkgs before. While this achieves your goal, I think it's not what build inputs are intended for.
