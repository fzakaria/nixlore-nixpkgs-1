From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 23 May 2024 07:12:56 +0000
Message-ID: <311836.rc1611124741@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1606050922@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1606050922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1611124741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/source.nix b/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  owner = "openbsd";
> +  repo = "src";
> +  rev = "19e99d061340840dc52e10ae9c02d78a0a455689";
> +  sha256 = "1061vb5m7k7q502bqsfrnnszjv9v66m0ksg5jka5jsdn6qa0fd9n";
> +}

This looks like it's working for me:

```nix
fetchcvs {
  cvsRoot = "anoncvs@anoncvs.fr.openbsd.org/cvs";
  module = "src";
  tag = "OPENBSD_7_5";
  sha256 = lib.fakeSha256;
}
```

In a shell you'd have to set CVS_RSH=ssh to match the behaviour of fetchcvs.

But actually, why can't we just use the source tarball they publish?

https://cdn.openbsd.org/pub/OpenBSD/7.5/src.tar.gz
