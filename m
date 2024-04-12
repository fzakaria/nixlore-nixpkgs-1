From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.signatureSearch: disable package
Date: Fri, 12 Apr 2024 22:52:44 +0000
Message-ID: <302194.c2052656691@nixpkgs.nixlore.dev>
In-Reply-To: <302194@nixpkgs.nixlore.dev>
References: <302194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302194#issuecomment-2052656691
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, it's here: [R/aa-global.R#L73](https://github.com/girke-lab/signatureSearch/blob/b64347cb80e1f2856033c254203310e3d1acf67c/R/aa-global.R#L73)

It's calling this function during package build:
```r
validLoad <- function(ehid){
    eh <- suppressMessages(ExperimentHub())
    tryCatch(suppressMessages(eh[[ehid]]), 
             error=function(e){
                 unlink(fileName(eh[ehid]))
                 eh[[ehid]]})
}
```
We'd need to patch + create a fixed output derivation for it, which doesn't look very practical here.
