From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmlto: use docbook-xml-ns package XSD files (offline mode)
Date: Thu, 03 Oct 2024 06:50:03 +0000
Message-ID: <301631.c2390652497@nixpkgs.nixlore.dev>
In-Reply-To: <301631@nixpkgs.nixlore.dev>
References: <301631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301631#issuecomment-2390652497
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/commit/6d24a9cf8384b08625e721c5a288b15a09abf7c8.

I believe we previously relied on `findXMLCatalogs` setup hook so the file would not be downloaded but it required adding `docbook-xsl-nons` to every consumer of `xmlto`, which is probably pointless if every use of `xmlto` requires it as the name would suggest.

In other toolchains where DocBook is only one of many supported formats and not always used, having it looked up through XML catalog at runtime might be desirable to avoid the hefty 22 MiB build time closure increase in cases that do not need `docbook-xsl-nons`.
