From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] chicken: 5.3.0 -> 5.4.0
Date: Sun, 21 Jul 2024 16:21:59 +0000
Message-ID: <328869.c2241703300@nixpkgs.nixlore.dev>
In-Reply-To: <328869@nixpkgs.nixlore.dev>
References: <328869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328869#issuecomment-2241703300
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could apply the patch, that is linked in the CVE to the chicken package itself only, but keep in mind that some eggs likely depend on that functionality without a new run of the update script. As you can see with the `dbus` egg for example, we needed to patch out the backticks because that feature presumably got deactivated in chicken 5.4.0. Other eggs may therefore break if we just patch out some expected functionality of chicken 5.3.0.

So whether downstream users deal with breakage in production for chicken 5.3.0 or 5.4.0 seems about the same to me.
