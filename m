From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Tue, 22 Apr 2025 02:45:45 +0000
Message-ID: <361571.rc2053243763@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2053023897@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2053023897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2053243763
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,124 @@
> [...]
> +```nix
> +{
> +  services.pihole-ftl = {
> +    enable = true;
> +    queryLogDeleter.enable = true;
> +    lists = [
> +      {
> +        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";

This is fine. It's just that one of the nice things I like about NixOS is that generally your configurations stay static. So how about:

```suggestion
        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
        # Or, if you prefer updating your blocklist alongside the rest of your system:
        # url = "file://${pkgs.stevenblack-blocklist}/hosts";
        # This will, of course, not perform automatic updates
```
