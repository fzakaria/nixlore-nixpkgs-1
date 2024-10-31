From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] xar: cannot build on x86_64-linux
Date: Thu, 31 Oct 2024 00:46:14 +0000
Message-ID: <352453.c2448761827@nixpkgs.nixlore.dev>
In-Reply-To: <352453@nixpkgs.nixlore.dev>
References: <352453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352453#issuecomment-2448761827
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Re: cctools-port**

When I updated cctools and ld64, cctools-port had not yet updated to the latest release. It wasn’t clear when it would be updated, so I opted to do a new port with a small set of vendored patches. It has since been, but I think it’s preferable to stick with our own patch set because it can be tailored to the needs of nixpkgs.

It’s possible I may be able to work on the Linux port for 25.05 (though 25.11 is more likely). The most likely approach is replacing Darwin-specific APIs with standards-based equivalents (e.g., Darwin-specific byteswap functions). Like the corecrypto replacement I did, these will be used on both platforms.

Longer term (once ld64 is fully dropped from Xcode), we should probably fork it into the NixOS org for further cleanup.
