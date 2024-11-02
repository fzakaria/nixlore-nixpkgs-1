From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kangaru: init at 4.3.2
Date: Sat, 02 Nov 2024 16:02:23 +0000
Message-ID: <349770.rc1826593565@nixpkgs.nixlore.dev>
In-Reply-To: <349770.rc1826586145@nixpkgs.nixlore.dev>
References: <349770@nixpkgs.nixlore.dev> <349770.rc1826586145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349770#discussion_r1826593565
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kangaru/package.nix b/pkgs/by-name/ka/kangaru/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kangaru";
> +  version = "4.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gracicot";
> +    repo = "kangaru";
> +    rev = "v${finalAttrs.version}";

It only makes a difference if there is a branch with the same name. See e.g. #352641 where this caused the fetch to fail.
