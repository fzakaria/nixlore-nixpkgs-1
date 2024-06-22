From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Sat, 22 Jun 2024 19:24:49 +0000
Message-ID: <320475.rc1649776012@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1649776012
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
> @@ -0,0 +1,23 @@
> [...]
> +  MK_TESTS = "no";
> +
> +  meta = with lib; {
> +    description = "FreeBSD syslog daemon";
> +    maintainers = with maintainers; [ artemist ];
> +    platforms = platforms.freebsd;
> +    license = licenses.bsd2;
> +  };

```suggestion
  meta = {
    description = "FreeBSD syslog daemon";
    maintainers = with lib.maintainers; [ artemist ];
    platforms = lib.platforms.freebsd;
    license = lib.licenses.bsd2;
  };
```
