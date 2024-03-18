From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 13:18:24 +0000
Message-ID: <296679.rc1528514437@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1528514437
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    sha256 =
> +      if stdenv.isLinux && stdenv.isAarch64 then
> +        "cb872723f3465619577532681fc5a779117133558c60014a8d543fb48ee0dbb4"
> +      else if stdenv.isLinux && stdenv.isx86_64 then
> +        "c33e2055359d98c36dfa953b56a7a556d911169db27f0f829c9eb41cf37ff615"
> +      else
> +        "";

What happens if this value is reached?

Consider using `builtins.throw` to create a meaningful error message.
