From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Fri, 02 May 2025 20:25:26 +0000
Message-ID: <396399.rc2072114208@nixpkgs.nixlore.dev>
In-Reply-To: <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev> <396399.patch.b67bf1607c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#discussion_r2072114208
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -78,6 +78,9 @@ in
>        description = ''
>          A file containing the auth key.
>          Tailscale will be automatically started if provided.
> +
> +        Services that bind to Tailscale IPs should order using {option}`systemd.services.<name>.after`
> +        `networking-online.target`.

```suggestion
        `network-online.target`.
```
