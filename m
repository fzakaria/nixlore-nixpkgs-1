From: "rayhem" <rayhem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.biothings-client: init at 0.3.1
Date: Mon, 30 Sep 2024 02:10:13 +0000
Message-ID: <344340.rc1780320308@nixpkgs.nixlore.dev>
In-Reply-To: <344340.rc1779848105@nixpkgs.nixlore.dev>
References: <344340@nixpkgs.nixlore.dev> <344340.rc1779848105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344340#discussion_r1780320308
X-GitHub-Login: rayhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  requests,
> +}:
> +buildPythonPackage rec {
> +  pname = "biothings-client";
> +  version = "0.3.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I rigged this up and tested it locally, but it appears as though the large majority of their tests make network calls to pull in data over the network (which I gather is [not allowed in a derivation](https://discourse.nixos.org/t/using-dns-in-a-nix-derivation-temporary-failure-in-name-resolution/20543/4). Is there a standard way to handle that?
