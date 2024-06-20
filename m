From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Thu, 20 Jun 2024 15:11:28 +0000
Message-ID: <320836.rc1647745220@nixpkgs.nixlore.dev>
In-Reply-To: <320836.rc1647668513@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev> <320836.rc1647668513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#discussion_r1647745220
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -267,6 +266,12 @@ in {
>              You can achieve this through setting `services.bluemap.eula = true`
>            '';
>          }
> +        { assertion = cfg.enableNginx -> cfg.host != null;
> +          message = ''
> +            You have enabled nginx to serve the bluemap webapp, but have not assigned a host
> +            to bluemap through setting `services.bluemap.host = "hostname"`

I liked this wording.
