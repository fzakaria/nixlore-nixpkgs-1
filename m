From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:55:46 +0000
Message-ID: <299409.rc1558005064@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1558005064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      Given an IP address and prefix length, creates an attribute set of network parameters.
> +
> +      # Example
> +
> +      ```nix
> +      _parse "192.168.0.1/24"
> +      => {
> +        address = "192.168.0.1";

Shouldn't this return something like `[ 192 168 0 1 ]`, such that other functions can more easily work with the data instead of having to re-parse it?
