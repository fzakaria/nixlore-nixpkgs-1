From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 01 Jun 2024 16:18:13 +0000
Message-ID: <287611.rc1623246180@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1623245388@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1623245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1623246180
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/kerberos-server.md b/nixos/modules/services/system/kerberos/kerberos-server.md
> @@ -0,0 +1,55 @@
> [...]
> +- The Heimdal documentation will sometimes assume that state is stored in `/var/heimdal`, but this module uses `/var/lib/heimdal` instead.
> +- Due to the heimdal implementation being chosen through `security.krb5.package`, it is not possible to have a system with one implementation of the client and another of the server.
> +- While `services.kerberos_server.settings` has a common freeform type between the two implementations, the actual settings that can be set can vary between the two implementations. To figure out what settings are available, you should consult the upstream documentation for the implementation you are using.
> +
> +## Upstream Documentation {#module-services-kerberos-server-upstream-documentation}
> +
> +- MIT Kerberos homepage: https://web.mit.edu/kerberos
> +- MIT Kerberos docs: https://web.mit.edu/kerberos/krb5-1.21/doc/index.html

Oh, actually. there is, I knew there was

```suggestion
- MIT Kerberos docs: https://web.mit.edu/kerberos/krb5-latest/doc/index.html
```
