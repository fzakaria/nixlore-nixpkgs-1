From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service times out
Date: Thu, 21 Mar 2024 08:28:21 +0000
Message-ID: <296953.c2011624382@nixpkgs.nixlore.dev>
In-Reply-To: <296953@nixpkgs.nixlore.dev>
References: <296953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296953#issuecomment-2011624382
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See #247608.

Thanks for the reference! I don't think I have `networking.useNetworkd` enabled, though - unclear whether it's the same issue?

> I use:
> 
> ```
> systemd.services.NetworkManager-wait-online = {
>     serviceConfig = {
>       ExecStart = [ "" "${pkgs.networkmanager}/bin/nm-online -q" ];
>     };
>   };
> ```

haven't checked what that does, but it indeed does appear to make switching fast again :)
