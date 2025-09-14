From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:28:39 +0000
Message-ID: <398587.rc2347244179@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347244179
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

Personally, I prefer to see "possible values" showing an actual code example, i.e. `` `"strict"` `` instead of `strict`.

Also, just a general tip for writing docs: we usually try to follow the [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) rule when writing markdown.

Sometimes that rule is forgotten, or when writing GFM it sometimes needs to be broken, but for non-GFM markdown it can usually be followed (the docs use CommonMark). 

_(This rule also serves to highlight excessively long sentences)_

For list items, you can match the indentation level to avoid breaking the list. E.g:

```markdown
Possible values:
- `"strict"`: Performs "strict" filtering as per RFC 3704.
  This check verifies that the in ingress interface is the same interface that would be used to send a packet reply to the source.
  That is, `ingress == egress`.
```
