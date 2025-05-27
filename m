From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 09:31:12 +0000
Message-ID: <410840.rc2108708706@nixpkgs.nixlore.dev>
In-Reply-To: <410840.rc2108675269@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev> <410840.rc2108675269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#discussion_r2108708706
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nekoray.nix b/nixos/modules/programs/nekoray.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +            if (allowedActionIds.indexOf(action.id) !== -1) {
> +              try {
> +                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
> +                var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
> +                if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
> +                  return polkit.Result.YES;
> +                } else {

`CAP_NET_ADMIN` allows modifying firewall rules, setting routing tables, and configuring network interfaces, while `CAP_NET_RAW` permits direct access to raw sockets. These two capabilities together effectively grant a program full control over network traffic. With both of them, a program can alter the domain name it presents to the network, change the default route, and hijack DNS servers, all without needing further privilege escalation. Therefore, if a malicious program already has these two capabilities, it wouldn’t need to "impersonate `nekobox_core`" just to access the three actions related to resolved; it could achieve them directly. This is why the design is considered secure.
