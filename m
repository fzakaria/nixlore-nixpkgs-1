From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Sun, 28 Jul 2024 21:52:14 +0000
Message-ID: <317881.rc1694343307@nixpkgs.nixlore.dev>
In-Reply-To: <317881.rc1694291536@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev> <317881.rc1694291536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#discussion_r1694343307
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -27,53 +30,124 @@ buildGoModule {
> [...]
> -    inherit (nixosTests) caddy;
> -    version = testers.testVersion {
> -      command = "${caddy}/bin/caddy version";
> -      package = caddy;
> -    };
> -  };
> +  nativeBuildInputs = [
> +    gnused

`gnused` is necessary to support Mac build targets, due to Mac using BSD `sed` by default, which has a different syntax for `sed -i`. See [this review of the previous PR](https://github.com/NixOS/nixpkgs/pull/259275/files/a33b02fa9d664f31dadc8a874eb1a5dbaa9f4ecf#r1463001643) and [this thread](https://stackoverflow.com/questions/4247068/sed-command-with-i-option-failing-on-mac-but-works-on-linux).
