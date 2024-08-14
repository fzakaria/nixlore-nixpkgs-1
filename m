From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package qdigidoc: cannot sign with SmartID
Date: Wed, 14 Aug 2024 08:01:42 +0000
Message-ID: <307927.c2288097843@nixpkgs.nixlore.dev>
In-Reply-To: <307927@nixpkgs.nixlore.dev>
References: <307927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307927#issuecomment-2288097843
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is about issues signing with SmartID (the mobile push thingie).

I tried to reproduce, and with a wiped `.digidocpp/` I got the following logs (and no push).

```
2024-08-14T07:58:52Z E [TSL.cpp:302] - TSL eu-lotl.xml signature is invalid
"OpenSC Project                   (2.20)" 
 "OpenSC smartcard framework       (0.25)" 
 Flags: 0
2024-08-14T07:58:54Z I [X509CertStore.cpp:63] - Loaded 0 certificates into TSL certificate store.
TSL loading finished
RIA.SmartID: "Failed to send request. Check your Smart-ID service access settings."
```

I think there's something wrong with the TSL and TSA setup, which is also impacting signing with ID Cards. See https://github.com/NixOS/nixpkgs/issues/334397, (which I initially confused with this one).
