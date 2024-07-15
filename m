From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: rename from trust-dns
Date: Mon, 15 Jul 2024 11:45:39 +0000
Message-ID: <316466.rc1677695862@nixpkgs.nixlore.dev>
In-Reply-To: <316466.rc1623255569@nixpkgs.nixlore.dev>
References: <316466@nixpkgs.nixlore.dev> <316466.rc1623255569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316466#discussion_r1677695862
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1017,7 +1017,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>  
>  - [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe
>    and secure from the ground up. Available as
> -  [services.trust-dns](#opt-services.trust-dns.enable).
> +  [services.trust-dns](options.html#opt-services.trust-dns.enable).

this change is required for the manual to build. otherwise:
```
$ nix-build nixos/release.nix -A manual.x86_64-linux
...
       > RuntimeError: failed to render manual manual.md
       > error:
       >        failed to render manual manual.md
       >
       > caused by:
       >         rendering release-notes/release-notes.md
       >
       > caused by:
       >  rendering release-notes/rl-2311.section.md
       >
       > caused by:
       > bad local reference, id #opt-services.trust-dns.enable not known
       For full logs, run 'nix log /nix/store/bhmzf4h92cghvjf980vn4ypdjh1k69r9-nixos-manual-html.drv'.
```

this seems to be because `mkRenamedOptionModule` hides the old option name from the docs. if it's absolutely forbidden to edit the old release notes, then the other way to fix this is to use `mkAliasOptionModule` instead, which will keep both `services.hickory-dns.*` and `services.trust-dns.*` visible in the docs.

it's a weird error. would love some advice if you've seen this before.
