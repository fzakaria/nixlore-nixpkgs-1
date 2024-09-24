From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Tue, 24 Sep 2024 05:12:30 +0000
Message-ID: <344086.c2370185073@nixpkgs.nixlore.dev>
In-Reply-To: <344086@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#issuecomment-2370185073
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a test run on my local system the following were fixed by that patch:

```
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-client-renegotiation-13.js
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-client-verify.js
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-multiple-cas-as-string.js
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-peer-certificate-encoding.js
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-sni-server-client.js
```

The following would still be pending:

```
       > out/Release/node /build/node-v20.17.0/test/parallel/test-tls-multi-key.js
```
