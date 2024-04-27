From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Sat, 27 Apr 2024 14:02:08 +0000
Message-ID: <290346.rc1581835655@nixpkgs.nixlore.dev>
In-Reply-To: <290346.patch.d09e847072fc@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev> <290346.patch.d09e847072fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#discussion_r1581835655
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
> @@ -73,7 +73,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        wants = [ "network-online.target" ];
>        after = ["network-online.target"];
> -      path = [ pkgs.curl ];
> +      path = with pkgs; [curl file gzip mktemp];

nit: This should be `[ curl file gzip mktemp ]` since lists in Nix have spaces between the braces and elements.
