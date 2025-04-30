From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootQuartz64B: Fix TPL binary
Date: Wed, 30 Apr 2025 03:06:50 +0000
Message-ID: <402958.c2840686520@nixpkgs.nixlore.dev>
In-Reply-To: <402958@nixpkgs.nixlore.dev>
References: <402958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402958#issuecomment-2840686520
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Echoing my other comment)

It's unneeded, they're the same.

```
~/.../bin/rk35 $ md5sum rk356*_ddr_{920,1056}MHz_v1.23.bin | sort -u
5db650a1c97fd572bdc96e5218fb9c02  rk3566_ddr_920MHz_v1.23.bin
5db650a1c97fd572bdc96e5218fb9c02  rk3568_ddr_920MHz_v1.23.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3566_ddr_1056MHz_v1.23.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3568_ddr_1056MHz_v1.23.bin
```

The RK3566 and RK3568 are largely the same, except for some peripherals.

Except for 1.19, where they did not update the rk3566 binary(??) they've been the same for a long time (elided)

```
~/.../bin/rk35 $ md5sum rk356*_ddr_{920,1056}MHz_v1.{1,2}*.bin | sed -e 's/\(rk35..\)_/\1 /' | sort -k3
18a77f72827861e1fe24e6806e504d5e  rk3566 ddr_1056MHz_v1.10.bin
18a77f72827861e1fe24e6806e504d5e  rk3568 ddr_1056MHz_v1.10.bin
3fd01c0404dfc2af280dc7901006ccc5  rk3566 ddr_1056MHz_v1.11.bin
3fd01c0404dfc2af280dc7901006ccc5  rk3568 ddr_1056MHz_v1.11.bin
df58898b7e63f0378dccd02678ba0423  rk3566 ddr_1056MHz_v1.12.bin
df58898b7e63f0378dccd02678ba0423  rk3568 ddr_1056MHz_v1.12.bin
ddb6a57c1c30ab9e720a011bd3c6f00d  rk3566 ddr_1056MHz_v1.13.bin
ddb6a57c1c30ab9e720a011bd3c6f00d  rk3568 ddr_1056MHz_v1.13.bin
2f1832f4ad1b6051bd1b23ef632023ce  rk3566 ddr_1056MHz_v1.14.bin
2f1832f4ad1b6051bd1b23ef632023ce  rk3568 ddr_1056MHz_v1.14.bin
3287beb2117f258882a0e1be63b01b3e  rk3566 ddr_1056MHz_v1.15.bin
3287beb2117f258882a0e1be63b01b3e  rk3568 ddr_1056MHz_v1.15.bin
40715f36653d20068881fb396d1f45e3  rk3566 ddr_1056MHz_v1.16.bin
40715f36653d20068881fb396d1f45e3  rk3568 ddr_1056MHz_v1.16.bin
9c8b82fa5b493ff553c2db670cd36800  rk3566 ddr_1056MHz_v1.17.bin
9c8b82fa5b493ff553c2db670cd36800  rk3568 ddr_1056MHz_v1.17.bin
fe229b928a6df80723fa60080532b510  rk3566 ddr_1056MHz_v1.18.bin
fe229b928a6df80723fa60080532b510  rk3568 ddr_1056MHz_v1.18.bin
9dec18f8575246f27e6fd74b57f5b861  rk3568 ddr_1056MHz_v1.19.bin
bb1d798d032787b31d1850837ea84474  rk3566 ddr_1056MHz_v1.20.bin
bb1d798d032787b31d1850837ea84474  rk3568 ddr_1056MHz_v1.20.bin
26bd3a6e64e74ea73f8dfa7a034161e7  rk3566 ddr_1056MHz_v1.21.bin
26bd3a6e64e74ea73f8dfa7a034161e7  rk3568 ddr_1056MHz_v1.21.bin
23ef5a546a9c50dc7f63f2235351c2d6  rk3566 ddr_1056MHz_v1.22.bin
23ef5a546a9c50dc7f63f2235351c2d6  rk3568 ddr_1056MHz_v1.22.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3566 ddr_1056MHz_v1.23.bin
9aef462eee359e8cf7ac1367dfd0f8d8  rk3568 ddr_1056MHz_v1.23.bin
8aee85a7f5459a79cc1950d84e241561  rk3566 ddr_920MHz_v1.10.bin
8aee85a7f5459a79cc1950d84e241561  rk3568 ddr_920MHz_v1.10.bin
b381dba71728d71f944a1a7475be2fae  rk3566 ddr_920MHz_v1.11.bin
b381dba71728d71f944a1a7475be2fae  rk3568 ddr_920MHz_v1.11.bin
fa2680bb2a69b21b564cc29f4d06f20d  rk3566 ddr_920MHz_v1.12.bin
fa2680bb2a69b21b564cc29f4d06f20d  rk3568 ddr_920MHz_v1.12.bin
c32a4a575040bfc5841fcd9ce6b26c92  rk3566 ddr_920MHz_v1.13.bin
c32a4a575040bfc5841fcd9ce6b26c92  rk3568 ddr_920MHz_v1.13.bin
6c53fd36d8cb789d53abf23a66ff85b2  rk3566 ddr_920MHz_v1.14.bin
6c53fd36d8cb789d53abf23a66ff85b2  rk3568 ddr_920MHz_v1.14.bin
8ff18555bf494c635e4ddce16b6b9bb6  rk3566 ddr_920MHz_v1.15.bin
8ff18555bf494c635e4ddce16b6b9bb6  rk3568 ddr_920MHz_v1.15.bin
a0f7d033768c640d71b8eb12919ad999  rk3566 ddr_920MHz_v1.16.bin
a0f7d033768c640d71b8eb12919ad999  rk3568 ddr_920MHz_v1.16.bin
2c05164c19fc17991a14d6cfbe555e97  rk3566 ddr_920MHz_v1.17.bin
2c05164c19fc17991a14d6cfbe555e97  rk3568 ddr_920MHz_v1.17.bin
1b88a59497fa25bc192e229c935033ec  rk3566 ddr_920MHz_v1.18.bin
1b88a59497fa25bc192e229c935033ec  rk3568 ddr_920MHz_v1.18.bin
1bb23e1b2524e77b51548a5689f9f1b5  rk3568 ddr_920MHz_v1.19.bin
a318d24e1a9ee976ab41cd18f14284c3  rk3566 ddr_920MHz_v1.20.bin
a318d24e1a9ee976ab41cd18f14284c3  rk3568 ddr_920MHz_v1.20.bin
ef2d2b2ffea3287c0aec3a05d75fefe8  rk3566 ddr_920MHz_v1.21.bin
ef2d2b2ffea3287c0aec3a05d75fefe8  rk3568 ddr_920MHz_v1.21.bin
ac4d19b9f8fb40f2fb9a203599900450  rk3566 ddr_920MHz_v1.22.bin
ac4d19b9f8fb40f2fb9a203599900450  rk3568 ddr_920MHz_v1.22.bin
5db650a1c97fd572bdc96e5218fb9c02  rk3566 ddr_920MHz_v1.23.bin
5db650a1c97fd572bdc96e5218fb9c02  rk3568 ddr_920MHz_v1.23.bin
```
