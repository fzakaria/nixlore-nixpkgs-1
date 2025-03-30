From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add networking.interfaces.<name>.ipv4.addresses.*.peer
Date: Sun, 30 Mar 2025 13:29:49 +0000
Message-ID: <394437.rc2020157930@nixpkgs.nixlore.dev>
In-Reply-To: <394437.patch.6b5044ec6ed1@nixpkgs.nixlore.dev>
References: <394437@nixpkgs.nixlore.dev> <394437.patch.6b5044ec6ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394437#discussion_r2020157930
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -200,14 +200,16 @@ let
>                  ${flip concatMapStrings ips (ip:
>                    let
>                      cidr = "${ip.address}/${toString ip.prefixLength}";
> +                    optionalPeer = lib.optionalString (ip.peer != null) (" " + ''peer "${ip.peer}"'');
> +                    optionalPeerForEcho = lib.optionalString (ip.peer != null) (" " + ''peer \"${ip.peer}\"'');

I know, I'm being nitpicky, but mixing `''` and `"` look very ugly and hard to read:

```suggestion
                    optionalPeer = lib.optionalString (ip.peer != null) (" peer \"${ip.peer}\"");
```

And later for echo:

```sh
echo ${lib.escapeShellArg "'ip addr replace \"${cidr}\"${optionalPeer} dev \"${i.name}\"' failed:"} "$out"
```

Of course, we could also just use `lib.escapeShellArg` everywhere, even if that would mean that I can no longer use hacks like eg. setting `address` to `1.2.3.4/16" dev "foo"\n...whatever i want...\n#`.
