From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/timesyncd: allow NTP servers advertised by DHCP to be used
Date: Fri, 23 Aug 2024 15:15:24 +0000
Message-ID: <335755.rc1729137660@nixpkgs.nixlore.dev>
In-Reply-To: <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
References: <335755@nixpkgs.nixlore.dev> <335755.patch.24e08d0e9b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335755#discussion_r1729137660
X-GitHub-Login: SuperSandro2000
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

```suggestion
    services.timesyncd = {
```
This is as worse as with lib over half the file. Keeping the types prefix has no real disadvantage.
