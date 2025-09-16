From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 16 Sep 2025 13:36:33 +0000
Message-ID: <398587.rc2352546852@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347244179@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347244179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2352546852
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
> @@ -0,0 +1,202 @@
> [...]
> +            "loose-forward"
> +            "no"
> +          ];
> +          description = ''
> +            Performs reverse path filtering (RPF) on IPv6 packets as per RFC 3704.
> +
> +            Possible values:
> +            - strict: Performs "strict" filtering as per RFC 3704. This check

Also: would such an "enum -> explanation" list make sense as a [definition list](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#definition-lists)? E.g.:

```markdown
`"strict"`
: Performs "strict" filtering as per RFC 3704.
  This check verifies that the in ingress interface is the same interface that would be used to send a packet reply to the source.
  That is, `ingress == egress`.

`"loose"`
: Performs "loose" filtering as per RFC 3704.
  This check only verifies that there is a route back to the source through any interface;
  even if it's not the same one on which the packet arrived.
```
