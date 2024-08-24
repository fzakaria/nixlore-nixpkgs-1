From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Sat, 24 Aug 2024 07:32:04 +0000
Message-ID: <335755.rc1729790148@nixpkgs.nixlore.dev>
In-Reply-To: <335755.rc1729137660@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.rc1729137660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729790148
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -2,33 +2,50 @@
> [...]
> +  cfg = config.services.timesyncd;
> +in
>  {
>  
>    options = {
>  
> -    services.timesyncd = {
> +    services.timesyncd = with types; {

To me, removing the types prefixes make the overall file much easier to read.
Example:

-  `type = nullOr (listOf str);` versus 
- `type = types.nullOr (types.listOf types.str);`

So, what exactly is wrong with using a [with-expression](https://nix.dev/manual/nix/2.24/language/syntax#with-expressions)?

I can change it back but I would like to understand what the disadvantages are for the next PRs.
