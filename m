From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sat, 17 Feb 2024 02:45:38 +0000
Message-ID: <278374.rc1493137271@nixpkgs.nixlore.dev>
In-Reply-To: <278374.patch.66129d5e2457@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.patch.66129d5e2457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1493137271
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
> @@ -0,0 +1,99 @@
> [...]
> +  enableOCR = true;
> +
> +  testScript = let
> +    settingsPages = [
> +      # Base pages
> +      { name = "wifi"; type = "internal"; element = "networks"; }
> +      { name = "bluetooth"; type = "internal"; element = "discoverable|None detected"; }
> +      { name = "vpn"; type = "internal"; element = "Add|Manual|Configuration"; }

Instead of `page.name != "vpn"`, how about `!(page.skipOCR or false)`

```suggestion
      { name = "vpn"; type = "internal"; element = "Add|Manual|Configuration"; skipOCR = true; }
```
