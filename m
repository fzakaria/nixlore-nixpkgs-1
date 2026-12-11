From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Fri, 11 Dec 2026 12:05:09 +0000
Message-ID: <578400.c7619859879@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-7619859879
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL has [decided](https://openssl-communities.org/d/ErURI8i1/outcome-upki-design-meeting-11-dec-2026) to add upki integration directly in 4.2.
It will directly link to the upki shared library (so no `dlopen`).

This will still require some major nixpkgs changes, as there's a circular dependency here (`upki` depends on openssl, but openssl with upki support depends on upki). We may need to do something like introduce `opensslMinimal` if we want to enable this globally.
