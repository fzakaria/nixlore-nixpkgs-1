From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Wed, 30 Apr 2025 22:56:53 +0000
Message-ID: <396399.rc2069617239@nixpkgs.nixlore.dev>
In-Reply-To: <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev> <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#discussion_r2069617239
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -78,6 +78,7 @@ in
>        description = ''
>          A file containing the auth key.
>          Tailscale will be automatically started if provided.
> +        Services that bind to Tailscale ip's should order After=network-online.target.service

```suggestion
        Services that bind to Tailscale IPs should order After=network-online.target
```
