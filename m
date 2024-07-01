From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: add openFirewall option
Date: Mon, 01 Jul 2024 10:45:05 +0000
Message-ID: <314525.r2151048332@nixpkgs.nixlore.dev>
In-Reply-To: <314525@nixpkgs.nixlore.dev>
References: <314525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314525#pullrequestreview-2151048332
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that we should configure listeners implicitly by default.
Protocol choices are, more often than not, quite custom for email servers.

In particular, I'd expect users of stalwart-mail to be using it for its JMAP
implementation instead of IMAP and SMTP submission. Not to mention the
listeners for Stalwart's admin API, web UI, manage sieve, LMTP, POP, and so on,
which may or may not be desirable depending on the setup.

(Also, if I recall correctly, the proposed default with TLS SMTP on port 465
is considered deprecated in favour of SMTP submission with STARTTLS on port
587).

I'd therefore prefer starting with a blank slate regarding the listeners,
allowing one to pick and choose to their explicit needs.

This goes together with the firewall configuration.
Opening all listener ports to the world does not seem to be fitting,
in particular for the admin endpoint or LMTP, that one should restrict
to local access, or the web and JMAP ports which are quite likely to stay
behind a reverse proxy like nginx.

Also, the proposed implementation seems to open firewall ports on all
interfaces, even when a listener is defined on a particular one. This seems
complicated to implement automatically with more granularity. So I think
it should also be left to the user to define manually here too.
