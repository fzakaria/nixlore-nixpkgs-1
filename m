From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: fix installing translations
Date: Sun, 05 Jan 2025 10:41:26 +0000
Message-ID: <370379.rc1903243485@nixpkgs.nixlore.dev>
In-Reply-To: <370379.patch.b4b301c5e0d7@nixpkgs.nixlore.dev>
References: <370379@nixpkgs.nixlore.dev> <370379.patch.b4b301c5e0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370379#discussion_r1903243485
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/src.nix b/pkgs/applications/office/paperwork/src.nix
> @@ -1,14 +1,40 @@
> [...]
> +    stdenv.mkDerivation {
> +      pname = "paperwork-patched-src";
> +      inherit version;
> +      src = actual_src;
> +
> +      patches = [
> +        # fix installing translations
> +        # remove on next release

Btw. one thing that I personally do when something is only temporary is adding an assertion on the version so that I immediately get an eval error and can remove the patch right away.
