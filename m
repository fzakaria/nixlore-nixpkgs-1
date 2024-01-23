From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 20:35:38 +0000
Message-ID: <282795.c1906876065@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#issuecomment-1906876065
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seing this for a few days:

```
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]: [14B blob data]
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        … while calling the 'head' builtin
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:          at /nix/store/rqdf3gfjq8zh488msnv62h03kkzr308q-source/lib/attrsets.nix:960:11:
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           959|         || pred here (elemAt values 1) (head values) then
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           960|           head values
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:              |           ^
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           961|         else
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        … while evaluating the attribute 'value'
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:          at /nix/store/rqdf3gfjq8zh488msnv62h03kkzr308q-source/lib/modules.nix:809:9:
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           808|     in warnDeprecation opt //
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:              |         ^
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:           810|         inherit (res.defsFinal') highestPrio;
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        (stack trace truncated; use '--show-trace' to show the full trace)
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        error:
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        Failed assertions:
Jan 23 08:00:33 kktdr nixos-upgrade-start[473727]:        - mopidy.service is ordered after 'network-online.target' but doesn't depend on it
Jan 23 08:00:33 kktdr systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
Jan 23 08:00:33 kktdr systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Jan 23 08:00:33 kktdr systemd[1]: Failed to start NixOS Upgrade.
```

I'm assuming mopidy also needs a patch?
