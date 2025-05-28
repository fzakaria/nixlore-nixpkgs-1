From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opshin: 0.24.1 -> 0.24.2
Date: Wed, 28 May 2025 14:15:16 +0000
Message-ID: <402433.c2916520286@nixpkgs.nixlore.dev>
In-Reply-To: <402433@nixpkgs.nixlore.dev>
References: <402433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402433#issuecomment-2916520286
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure what's the way to go. I think the root of the issue is that https://github.com/Python-Cardano/pycardano/blob/main/pycardano/serialization.py#L39 does nothing when using C extensions cause it does not influence https://github.com/agronholm/cbor2/blob/master/source/decoder.c#L1171 in the slightest. I believe they do it cause [upstream](https://github.com/IntersectMBO/cardano-ledger/blob/9d65b0d9d1fb0a88f9a31cf2cdc684744e66dcea/eras/conway/impl/cddl-files/extra.cddl#L5-L12) uses tag 258 for both ordered and unordered sets.
In an ideal world I'd like to detect if any python dep propagates non-c variant of cbor2 and force other deps to use that one instead but no idea if that's even possible to implement.
Using non-C variant as the default is also an option of course but that will impact performance of everybody else that does not mess with initial semantic decoders, and quick [github search](https://github.com/search?q=%22cbor2._decoder.semantic_decoders.pop%22&type=code) shows that pycardano is the only one doing that.
