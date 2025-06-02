From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Mon, 02 Jun 2025 20:38:53 +0000
Message-ID: <407034.rc2122109873@nixpkgs.nixlore.dev>
In-Reply-To: <407034.patch.223d142ea085@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.patch.223d142ea085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2122109873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -410,8 +410,9 @@ in
>    drawterm = discoverTests (import ./drawterm.nix);
>    drbd = runTest ./drbd.nix;
>    druid = handleTestOn [ "x86_64-linux" ] ./druid { };
> -  drbd-driver = runTest ./drbd-driver.nix;
> -  dublin-traceroute = runTest ./dublin-traceroute.nix;
> +  drupal = runTest ./drupal.nix;
> +  drbd-driver = handleTest ./drbd-driver.nix { };
> +  dublin-traceroute = handleTest ./dublin-traceroute.nix { };

Why those two tests has changed from `runTest` to `handleTest` ? I guess this is during the rebase?
