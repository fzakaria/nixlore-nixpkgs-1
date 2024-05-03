From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Fri, 03 May 2024 07:18:19 +0000
Message-ID: <308138.c2092446507@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2092446507
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have multiple `linuxPackages` for the same reason.

This isn't totally analogous, because most packages (apart from kernel modules) don't care about linuxPackages.  (They might use linuxHeaders, but we don't provide multiple versions of that because it's backwards-compatible.)  But here, _all_ packages would have to be built separately for each FreeBSD release.

How often is building the "bleeding edge" something normal FreeBSD users are likely to want to do?  Wouldn't it generally be fine to build packages for the oldest version of FreeBSD we want to support, since we've established that FreeBSD is backwards compatible?

We don't provide any special mechanism to allow Linux developers to build against new versions of the kernel headers, but it's simple enough to do in an overlay without needing a global config option (which are generally difficult to work with in Nixpkgs due to us not being able to specify global defaults, among other things):

```nix
final: super: {
  linuxHeaders = linuxHeaders.overrideAttrs ({ ... }: {
    # …
  })
}
```

Could we make FreeBSD similar?

```nix
final: super: {
  freebsd = freebsd.override {
    version = "…";
    hashes = { /* … */ };
  };
}
```
