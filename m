From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix-tlspol: init
Date: Fri, 20 Jun 2025 22:15:45 +0000
Message-ID: <415482.c2993033504@nixpkgs.nixlore.dev>
In-Reply-To: <415482@nixpkgs.nixlore.dev>
References: <415482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415482#issuecomment-2993033504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The permissions for the socket are not correct in the current form:

```
Jun 21 00:06:49 mail postfix/smtp[1735518]: warning: connect to /run/postfix-tlspol/tlspol.sock: Permission denied
Jun 21 00:06:49 mail postfix/smtp[1735518]: warning: table socketmap:unix:/run/postfix-tlspol/tlspol.sock:QUERYwithTLSRPT lookup error: Permission denied
Jun 21 00:06:49 mail postfix/smtp[1735518]: warning: socketmap:unix:/run/postfix-tlspol/tlspol.sock:QUERYwithTLSRPT lookup error for "example.com"
Jun 21 00:06:49 mail postfix/smtp[1735518]: warning: smtp_tls_policy_maps, next-hop destination "example.com": policy table lookup error
Jun 21 00:06:49 mail postfix/smtp[1735518]: warning: TLS policy lookup for example.com/mail.example.com: client TLS configuration problem
```
