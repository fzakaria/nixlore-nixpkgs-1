From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Mon, 11 Mar 2024 07:54:58 +0000
Message-ID: <292120.rc1519275180@nixpkgs.nixlore.dev>
In-Reply-To: <292120.rc1506373401@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.rc1506373401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1519275180
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "kana";
> +  version = "1.4";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "fkinoshita";
> +    repo = "Kana";
> +    rev = "v${version}";

`finalAttrs` is preferable in cases where attributes of the derivation are [actually used within the derivation](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) - here the only places where it's used are in `src` and `cargoDeps`, which doesn't really save much effort when someone goes to override.

And this specific usage is at least somewhat contentious: see https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979224605

I do not consider this worth blocking a review on.
