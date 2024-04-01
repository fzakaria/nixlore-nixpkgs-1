From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:04:41 +0000
Message-ID: <299409.c2030264876@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#issuecomment-2030264876
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @djacu in your previous PR you included a `subnetMaskToBitMask` function which was very useful to me - any chance of including that functionality here?
> 
> for example...
> 
> ```nix
> let
>   droplet = ...; # JSON information from my vps provider
> in
> {
>   networking.interfaces.eth0.ipv4 = {
>     addresses = [
>       {
>         address = droplet.public.ipv4.ip_address;
>         prefixLength = with net.ipv4; subnetMaskToBitMask (cidrToIpAddress droplet.public.ipv4.netmask);
>       }
>     ];
>   };
> }
> ```

@aanderse yes! The plan is incrementally add many of the features in the previous PR and some new ones I found while looking at other implementations.
