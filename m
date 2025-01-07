From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt_2: init at 2.1.1
Date: Tue, 07 Jan 2025 03:51:45 +0000
Message-ID: <371053.rc1904874685@nixpkgs.nixlore.dev>
In-Reply-To: <371053.rc1903517396@nixpkgs.nixlore.dev>
References: <371053@nixpkgs.nixlore.dev> <371053.rc1903517396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371053#discussion_r1904874685
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
> @@ -1,38 +1,60 @@
> [...]
> +  '';
> +
> +  dontNpmPrune = true;
>  
>    passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
>    passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

> Hi there, I recommend stopping making those suggestions. Efforts are really burned by doing pointless work of removing what boils down to taste most of the time If you really care about `with lib;`, consider writing automation that will take care of this automatically and enforce it in CI.

I was cooking this PR this afternoon. It still has some rough edges like not detecting some breakages because of with. I'm going to continue it tomorrow.

https://github.com/NixOS/nixpkgs/pull/371665
