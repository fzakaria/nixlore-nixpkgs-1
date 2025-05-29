From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 17:53:56 +0000
Message-ID: <411870.c2920147370@nixpkgs.nixlore.dev>
In-Reply-To: <411870@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#issuecomment-2920147370
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `optional-dependencies` missing
> > 
> > 
> > None are visible in the source.
> 
> https://github.com/apache/pulsar-client-python/blob/v3.7.0/setup.py#L80

You're always teaching me something new and I'm grateful for it.

This creates a conundrum: the `functions` option wants `apache-bookkeeper-client` but it (and the rest of apache bookkeeper) aren't in nixpkgs. 

Furthermore, `pulsar-client`'s main consumer is `chromadb` whichhas been working fine without the optional dependencies. 

My thought is to call `pythonRemoveDeps` on the apache bookkeeper client lib with a note. Does that sound right to you?
