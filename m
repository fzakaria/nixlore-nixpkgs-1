From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Fri, 28 Mar 2025 13:37:42 +0000
Message-ID: <344875.c2761392673@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2761392673
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been doing that. Tried the `ca-no-trust-rules-bundle.crt` as well in case there was some issue with the Amazon Root CA 1 which appears to be the base certificate for HTTP.

Tried to see if the DCV protocol over QUIC is using a different certificate chain. Unfortunately `openssl s_client -quic -alpn Dcv20Basic -showcerts -connect b87a90e0-9690-11ec-8a6a-0e031cc8c5dd-01.prod.us-east-1.highlander.aws.a2z.com:4195` is not showing anything, probably because I'm just guessing the alpn value and the protocol isn't getting far enough:
```
Connecting to 2600:1f28:34c:b3::dc9e
CONNECTED(00000003)
40376919E97F0000:error:0A0000CF:SSL routines:quic_do_handshake:protocol is shutdown:ssl/quic/quic_impl.c:1719:
---
no peer certificate available
---
No client certificate CA names sent
---
SSL handshake has read 0 bytes and written 0 bytes
Verification: OK
---
New, (NONE), Cipher is (NONE)
Secure Renegotiation IS NOT supported
Compression: NONE
Expansion: NONE
No ALPN negotiated
SSL-Session:
    Protocol  : TLSv1.3
    Cipher    : 0000
    Session-ID:
    Session-ID-ctx:
    Resumption PSK:
    PSK identity: None
    PSK identity hint: None
    SRP username: None
    Start Time: 1743167229
    Timeout   : 7200 (sec)
    Verify return code: 0 (ok)
    Extended master secret: no
    Max Early Data: 0
---
```

curl is no help because this is using the DCV protocol.

Next step is to strace the client when running in an Ubuntu VM.
