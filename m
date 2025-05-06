From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 06 May 2025 04:11:36 +0000
Message-ID: <361571.rc2074703699@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.727fe21d5dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2074703699
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.md b/nixos/modules/services/web-apps/pihole-web.md
> @@ -0,0 +1,19 @@
> [...]
> +
> +Example configuration:
> +
> +```nix
> +{
> +  services.pihole-web = {
> +    enable = true;
> +    port = 80;

There is no `port` option for `pihole-web`. This example should be:
```
    pihole-web = {
      enable = true;
      ports = [
        "80r"
      ];
    };
```
