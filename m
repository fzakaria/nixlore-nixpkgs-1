From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.18.2 -> 5.19.0
Date: Fri, 02 May 2025 08:00:43 +0000
Message-ID: <401305.rc2071247975@nixpkgs.nixlore.dev>
In-Reply-To: <401305.patch.bb4d872f258e@nixpkgs.nixlore.dev>
References: <401305@nixpkgs.nixlore.dev> <401305.patch.bb4d872f258e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401305#discussion_r2071247975
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/electron.nix b/pkgs/by-name/ti/tidal-hifi/electron.nix
> @@ -0,0 +1,30 @@
> [...]
> +  hash = "sha256-AkPKeG7MrCBlk41qXZxFPRukUPRcIUanq6fJPx5d3RU=";
> +  stripRoot = false;
> +
> +}).overrideAttrs
> +  (
> +    final: _: {
> +      inherit version;
> +      pname = "castlabs-electron";

I think you would also need to override `name` if you want this to show up in the error message. Right now it says

```
Package ‘source’ in nixpkgs/pkgs/by-name/ti/tidal-hifi/electron.nix:21 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.
```
