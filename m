From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 29 Jan 2024 19:29:05 +0000
Message-ID: <284812.rc1470098546@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470098546
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +let
> +  cfg = config.programs.nist-feed;
> +in
> +{
> +  options = {
> +    programs.nist-feed = {
> +      enable = mkEnableOption (mdDoc "NIST Feed notifies you about the newest published CVEs.");

`mkEnableOption` automatically adds `Whether to enable` and prepends `.` to the message, which makes this a bit weird gramatically. Maybe something like this would be better?

```suggestion
      enable = mkEnableOption (mdDoc "NIST Feed, which notifies you about the newest published CVEs");
```
