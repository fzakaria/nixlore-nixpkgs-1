From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 22:13:28 +0000
Message-ID: <299618.c2027784329@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2027784329
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for your work!
>
> I'm not very familiar with D, but when compiling d-serve I get these warnings:
>
> ```
>      Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.14.0 <0.18.0 in package dfmt. Need to "dub upgrade"?
>      Warning Selected package dscanner 0.12.2 does not match the dependency specification 0.11.1 in package workspace-d. Need to "dub upgrade"?
>      Warning Selected package dsymbol 0.11.3 does not match the dependency specification 0.13.0 in package dscanner. Need to "dub upgrade"?
>      Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.14.0 <0.18.0 in package dsymbol. Need to "dub upgrade"?
>      Warning Selected package libddoc 0.7.4 does not match the dependency specification ~>0.8.0 in package dscanner. Need to "dub upgrade"?
>      Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.13.0 <0.18.0 in package libddoc. Need to "dub upgrade"?
>      Warning Selected package libdparse 0.19.4 does not match the dependency specification 0.19.2 in package dscanner. Need to "dub upgrade"?
>      Warning Selected package libdparse 0.19.4 does not match the dependency specification 0.17.0 in package workspace-d. Need to "dub upgrade"
> ```
>
> is it due to dub-to-nix?

I believe it's an upstream issue: they have a `dub.selections.json`, but the selected versions are not in the expected version bounds... I have no idea why, though. We could regenerate the selections file, that would get rid of the warnings.
