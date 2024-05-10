From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: replace libbeidpkcs11.so with opensc-pkcs11.so library
Date: Fri, 10 May 2024 18:53:29 +0000
Message-ID: <309085.c2105114535@nixpkgs.nixlore.dev>
In-Reply-To: <309085@nixpkgs.nixlore.dev>
References: <309085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309085#issuecomment-2105114535
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now we have a situation where there is still a conflict between eid-mw and steam due to the libbeidpkcs11.so  library if we do not implement/merge this pull request.

At the same time, the eid-mw team state:

"Conflict with the OpenSC PKCS#11 module
The OpenSC module claims it supports the Belgian eID card, but it only
supports applet 1.7, not 1.8. The result is that users who have OpenSC
installed may or may not successfully authenticate, depending on whether
their browser prefers OpenSC over the eID software (or not).

To avoid this situation, we can conflict with OpenSC. Users who need
OpenSC for other things will hate us for that, but that can't be helped."

See here:
https://github.com/Fedict/eid-mw/commit/11daff9b62d49db719579c5bb39063bd796dbd89

However, I can tell you that I tested eid-nssdb with opensc-pkcs11.so library on google-chrome-stable browser and the eid card reader worked fine with that combination on NixOS unstable.....
