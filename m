From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 21:38:49 +0000
Message-ID: <299618.r1969615581@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#pullrequestreview-1969615581
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work!

I'm not very familiar with D, but when compiling d-serve I get these warnings:
```
     Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.14.0 <0.18.0 in package dfmt. Need to "dub upgrade"?
     Warning Selected package dscanner 0.12.2 does not match the dependency specification 0.11.1 in package workspace-d. Need to "dub upgrade"?
     Warning Selected package dsymbol 0.11.3 does not match the dependency specification 0.13.0 in package dscanner. Need to "dub upgrade"?
     Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.14.0 <0.18.0 in package dsymbol. Need to "dub upgrade"?
     Warning Selected package libddoc 0.7.4 does not match the dependency specification ~>0.8.0 in package dscanner. Need to "dub upgrade"?
     Warning Selected package libdparse 0.19.4 does not match the dependency specification >=0.13.0 <0.18.0 in package libddoc. Need to "dub upgrade"?
     Warning Selected package libdparse 0.19.4 does not match the dependency specification 0.19.2 in package dscanner. Need to "dub upgrade"?
     Warning Selected package libdparse 0.19.4 does not match the dependency specification 0.17.0 in package workspace-d. Need to "dub upgrade"
```
is it due to dub-to-nix?

Also, a pet peeve of mine: can you set strictDeps to true by default like for python, ocaml, go and a few other language specific builders? this should optimally be true by default all the time, but we keep false by default to avoid breaking everything. In the case of the d ecosystem in nixpkgs, we are starting from nearly zero so let's use the occasion to have good defaults.
