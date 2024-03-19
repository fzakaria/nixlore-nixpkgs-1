From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscache: Provide explicit group for "dnscache" user
Date: Tue, 19 Mar 2024 22:21:31 +0000
Message-ID: <296745.rc1531192947@nixpkgs.nixlore.dev>
In-Reply-To: <296745.patch.1c3060f7f8d2@nixpkgs.nixlore.dev>
References: <296745@nixpkgs.nixlore.dev> <296745.patch.1c3060f7f8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296745#discussion_r1531192947
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
> @@ -86,7 +86,11 @@ in {
> [...]
>    config = mkIf config.services.dnscache.enable {
>      environment.systemPackages = [ pkgs.djbdns ];
> -    users.users.dnscache.isSystemUser = true;
> +    users.users.dnscache = {
> +        isSystemUser = true;
> +        group = "dnscache";
> +    };
> +    users.groups.dnscache = {};

Can the service be converted to DynamicUser instead?
