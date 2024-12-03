From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.philips_airpurifier_coap: init at 0.28.0, python3Packages.aioairctrl: init at 0.2.5
Date: Tue, 03 Dec 2024 18:50:31 +0000
Message-ID: <359651.rc1868236628@nixpkgs.nixlore.dev>
In-Reply-To: <359651.patch.30380af03328@nixpkgs.nixlore.dev>
References: <359651@nixpkgs.nixlore.dev> <359651.patch.30380af03328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359651#discussion_r1868236628
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/philips_airpurifier_coap/package.nix b/pkgs/servers/home-assistant/custom-components/philips_airpurifier_coap/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-yoaph/R3c4j+sXEC02Hv+ixtuif70/y6Gag5NBpKFLs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace custom_components/philips_airpurifier_coap/manifest.json --replace-fail 'getmac==0.9.4' 'getmac>=0.9.4'
> +  '';
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

I plan to update the docs soon.
