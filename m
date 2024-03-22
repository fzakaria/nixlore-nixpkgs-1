From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Fri, 22 Mar 2024 20:00:22 +0000
Message-ID: <298150.c2015815945@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2015815945
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experiencing the same issue regardless of the nixpkgs-branch I'm using for fprintd. I've asked in the matrix channel and @NickCao came up with this overlay to skip the broken (timeout) test for the moment:

```
fprintd = prev.fprintd.overrideAttrs (_: { 
    mesonCheckFlags = [ 
      "--no-suite" "fprintd:TestPamFprintd"
    ]; 
  });
```
~(currently testing)~
