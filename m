From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Mon, 27 Nov 2023 16:07:53 +0000
Message-ID: <261704.rc1406400917@nixpkgs.nixlore.dev>
In-Reply-To: <261704.r1750818693@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.r1750818693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1406400917
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dublin-traceroute/default.nix b/pkgs/tools/networking/dublin-traceroute/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    maintainers = with maintainers; [ baloo ];
> +    platforms = platforms.unix;
> +    mainProgram = "dublin-traceroute";
> +  };
> +
> +  passthru.tests = {
> +    inherit (nixosTests) dublin-traceroute;
> +  };

I usually silence the `attribute-ordering` warnings in nixpkgs-hammering, but `meta` is strictly preferred to be the last attribute.
```
warning: attribute-ordering
The attribute “passthru” should preferably come before “meta” attribute in the expression.

Near /dev/shm/nixpkgs-review/pr-261704/nixpkgs/pkgs/tools/networking/dublin-traceroute/default.nix:24:3:
   |
24 |   meta = with lib; {
   |   ^
Near /dev/shm/nixpkgs-review/pr-261704/nixpkgs/pkgs/tools/networking/dublin-traceroute/default.nix:33:3:
   |
33 |   passthru.tests = {
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
```
