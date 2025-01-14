From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 16:32:19 +0000
Message-ID: <370232.c2590480515@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2590480515
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @ShamrockLee mentioned previously it's very important to acknowledge is the following:

`final` in `transformAttrs` is the actual `finalAttrs` that's coming from inside `mkDerivation`
On the other hand, `overridePythonAttrs` is just a slap-on solution, so it only works in terms of the uppermost layer of attributes, so `final` in `overridePythonAttrs` means the fix-point of the args that will then be passed to `transformAttrs`. 

Note:
to this day `overridePythonAttrs` doesn't know about whether the current package has been already `overrideAttrs`-ed, so it will gladly remove the effects of `overrideAttrs`, if done
