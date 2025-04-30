From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Wed, 30 Apr 2025 23:32:55 +0000
Message-ID: <393772.rc2069663617@nixpkgs.nixlore.dev>
In-Reply-To: <393772.rc2017442583@nixpkgs.nixlore.dev>
References: <393772@nixpkgs.nixlore.dev> <393772.rc2017442583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393772#discussion_r2069663617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/octoprint.nix b/nixos/tests/octoprint.nix
> @@ -14,6 +14,7 @@ import ./make-test-python.nix (
>          environment.systemPackages = with pkgs; [ jq ];
>          services.octoprint = {
>            enable = true;
> +          package = pkgs.octoprint;

I don't think we want this because if we ever change the default of the package option we won't notice that the test is running something else.
