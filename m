From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 01:15:48 +0000
Message-ID: <305538.rc1597531076@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597531076
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,607 @@
> [...]
> +            "udp6"
> +          ]);
> +          default = null;
> +          description = ''
> +            The protocol used for this service (tcp, tcp4, tcp6, udp, udp4, udp6). This string argument is optional.
> +            tcp4, udp4: These arguments are used to bind the service to IPv4 only.
> +            tcp6, udp6: These arguments are used to bind the service to IPv6 only, if the operating system supports this.
> +            tcp, udp: These arguments are used to bind to both IPv4 and IPv6 if possible.

```suggestion
            Protocol used for Cyrus.
            - `tcp`: Attempt to use TCP with both IPv4 and IPv6 if possible.
            - `udp`: Attempt to use UDP with both IPv4 and IPv6 if possible.
            - `tcp4`: Similar to `tcp` but only uses IPv4.
            - `tcp6`: Similar to `tcp` but only uses IPv6.
            - `udp4`: Similar to `udp` but only uses IPv4.
            - `udp6`: Similar to `udp` but only uses IPv6.
```
