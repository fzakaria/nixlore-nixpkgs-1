From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knock: init at 0.8
Date: Wed, 04 Dec 2024 07:29:44 +0000
Message-ID: <356740.rc1868848052@nixpkgs.nixlore.dev>
In-Reply-To: <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev> <356740.patch.bed6f9f48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740#discussion_r1868848052
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --replace-fail "dist_sbin_SCRIPTS = src/knock_helper_ipt.sh" "" \
> +      --replace-fail "sysconf_DATA = knockd.conf" "" \
> +      --replace-fail "dist_doc_DATA = README.md TODO ChangeLog COPYING" "" \
> +      --replace-fail "src/knock_helper_ipt.sh" ""
> +  '';
> +
> +  meta = {
> +    description = "A port-knocking implementation";

```suggestion
    description = "Port-knocking implementation";
    longDescription = ''
      This is a port-knocking server/client. Port-knocking is
      a method where a server can sniff one of its interfaces
      for a special "knock" sequence of port-hits. When
      detected, it will run a specified event bound to that port
      knock sequence. These port-hits need not be on open
      ports, since we use libpcap to sniff the raw interface traffic.
    '';
```
