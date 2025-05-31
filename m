From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet-messenger-cli: init at 0.3.1
Date: Sat, 31 May 2025 01:25:08 +0000
Message-ID: <403256.rc2116970877@nixpkgs.nixlore.dev>
In-Reply-To: <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
References: <403256@nixpkgs.nixlore.dev> <403256.patch.e89b17de0bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403256#discussion_r2116970877
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/messenger-cli.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8Iby3IZXEZJ1dqVV62xDzXx/qq7JKhVtn6ZLb697ZSw=";
> +  };
> +
> +  env.INSTALL_DIR = (placeholder "out") + "/";
> +

sorry to nitpick, but consider adding `strictDeps = true;` its generally considered to be a good practice nowadays + helps ensure cross compilation works.
