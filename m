From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 10:03:48 +0000
Message-ID: <416086.rc2332871162@nixpkgs.nixlore.dev>
In-Reply-To: <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.patch.d24f103572bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2332871162
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +53,49 @@ in
> [...]
> +    mkEUI64Suffix =
> +      mac:
> +      pipe mac [
> +        # match mac address
> +        (match "^([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})[-:.]?([0-9A-Fa-f]{2})$")
> +
> +        # check if there are matches
> +        (matches: if matches == null then throw ''"${mac}" doesn't meet MAC address criteria'' else matches)

Error message could also include a hint of the expected format:

```suggestion
       throw ''"${mac}" is not a valid MAC address (expected 6 octets of hex digits)''
```
