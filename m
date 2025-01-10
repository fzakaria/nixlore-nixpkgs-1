From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `curl` to retrieve a HTTPS url that requires a self-signed certificate fails on macOS
Date: Fri, 10 Jan 2025 00:44:20 +0000
Message-ID: <337982.c2581516212@nixpkgs.nixlore.dev>
In-Reply-To: <337982@nixpkgs.nixlore.dev>
References: <337982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337982#issuecomment-2581516212
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that this is caused by:

- Apple OpenSSL having some kind of undocumented patches that only affect `openssl s_client` and presumably curl when using OpenSSL that cause it to use the keychain. These don't affect `openssl verify`.
- Apple curl also supporting using SecureTransport, which also uses the keychain for certificates.

A fix here would be to possibly grab Apple's patches, assuming that they are open source (uh. hopefully.) and use them on macOS in nixpkgs, *or* to configure nixpkgs curl to use SecureTransport. Both of these seem okay to me at least.
