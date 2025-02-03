From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 21:22:00 +0000
Message-ID: <302688.c2632104368@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632104368
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke , breaking changes are crappy, and it's easy to miss things in the manual, but the 24.11 release notes ( https://nixos.org/manual/nixos/stable/release-notes ) notes:

> openssh and openssh_hpn are now compiled without Kerberos 5 / GSSAPI support in an effort to reduce the attack surface of the components. Users needing this support can use the new opensshWithKerberos and openssh_hpnWithKerberos package flavors (e.g. programs.ssh.package = pkgs.openssh_gssapi).

Does this work for you:

```
programs.ssh.package = pkgs.opensshWithKerberos;
```

?

> Also the statement "in an effort to reduce the attack surface" definitely needs citation

NixOS maintainers use their best judgement, and "enabling fewer features reduces attack surface" is a broad best practice in the space. Clear citations aren't always available.

In this case though, from the maintainer of OpenSSH: https://cybervillains.com/@djm/112192735215160932
