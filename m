From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Tue, 19 Nov 2024 15:58:53 +0000
Message-ID: <356339.c2486112132@nixpkgs.nixlore.dev>
In-Reply-To: <356339@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#issuecomment-2486112132
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really interested in ipv6 feature. How can I help to test this? In case of implementation I think we can do something like this:
> 
> ```nix
> (lib.mkIf cfg.configureFirewall {
>   networking.firewall.extraCommands =
>     let
>       httpParams = lib.optionalString (
>         cfg.httpMode == "first"
>       ) "-m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6";
> 
>       udpPorts = lib.concatStringsSep "," cfg.udpPorts;
>       iptablesCommands = [ "iptables" ] ++ lib.optional (cfg.ipv6) "ip6tables";
>       mkIptablesRules =
>         command:
>         ''
>           ${command} -t mangle -I POSTROUTING -p tcp --dport 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
>         ''
>         + lib.optionalString (cfg.httpSupport) ''
>           ${command} -t mangle -I POSTROUTING -p tcp --dport 80 ${httpParams} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
>         ''
>         + lib.optionalString (cfg.udpSupport) ''
>           ${command} -t mangle -A POSTROUTING -p udp -m multiport --dports ${udpPorts} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
>         '';
>     in
>     lib.concatMapStrings mkIptablesRules iptablesCommands;
> })
> ```

Is replacing `iptables` with `ip6tables` is the only requirement for zapret? If so, this should be easy. I'll try to draft it within a day, could you test it, please? I'll ping you on GH.
