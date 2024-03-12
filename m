From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg: init at 0.2.18
Date: Tue, 12 Mar 2024 20:35:36 +0000
Message-ID: <295222.rc1522079960@nixpkgs.nixlore.dev>
In-Reply-To: <295222.patch.a83d80974142@nixpkgs.nixlore.dev>
References: <295222@nixpkgs.nixlore.dev> <295222.patch.a83d80974142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295222#discussion_r1522079960
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg/package.nix b/pkgs/by-name/gg/gg/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +buildGoModule rec{
> +  pname = "gg";
> +  version = "0.2.18";
> +
> +  src = fetchFromGitHub {
> +    owner = "mzz2017";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
