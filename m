From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Thu, 15 Aug 2024 08:07:39 +0000
Message-ID: <333779.c2290858020@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2290858020
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wondering what happend and tried to analyse it. My conclusion is that the file at the upstream url was previously not compressed even though it ended in .gz.
> 
> I tested it like this:
> 
> ```shell
> wget http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz
> nix hash file dkjson-2.8.tar.gz
> gunzip dkjson-2.8.tar.gz
> nix hash file dkjson-2.8.tar --base32
> ```
> 
> and the first hash is `sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=` and the second one is `0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9`. These are exactly the changes in this PR (https://github.com/NixOS/nixpkgs/pull/333779/files#diff-5907dc7a16a18d3c7ce0d98e89c9c340d2fd2686e20a1592371bb1bb11b3ba89L425-R425) so I assume that we are _not_ seeing a supply chain attack.
> 
> Frankly I am a little disappointed that none of @GaetanLepage or the reviewers @mrcjkb and @al3xtjames seem to consider the potential for a supply chain attack. Or did you just not write the investigation down here?

Thank you very much for taking the time to investigate this.

To answer your question, no, I haven't suspected a supply-chain attack. I get tricked by the caching of source archives by nix quite often, which leads my `nixpkgs-review` to appear successful while the hash is actually wrong.
This time, I assumed that it was simply yet another occurrence of this mistake. I should have definitely taken a closer look.
Thanks once again for your careful look.
