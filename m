From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acme: Fix fullchain validation
Date: Thu, 03 Oct 2024 08:31:24 +0000
Message-ID: <346023.c2390829466@nixpkgs.nixlore.dev>
In-Reply-To: <346023@nixpkgs.nixlore.dev>
References: <346023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346023#issuecomment-2390829466
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the `openssl crl2pkcs7 -nocrl -certfile /var/lib/acme/{cert_name}/fullchain.pem` invocation to a command only taking the first cert (everything before the first "END CERTIFICATE", and then peeks at the DNS names, rather than subject, which contains all names, including what's in the subject.

The PR comment also says why:

> In the next release of Pebble, the certificate
subject is no longer populated with a useful domain name. This change will refactor the fullchain validation assertions to avoid checking the subject line.

Changes LGTM, and were tested with both pebble versions, so let's merge this!
