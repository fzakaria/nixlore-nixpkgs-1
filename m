From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 04 Sep 2025 13:48:18 +0000
Message-ID: <404663.c3253823395@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3253823395
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If possible, we should vendor the blobs ourselves
> 
> [@hustlerone](https://github.com/hustlerone) What is the best way to go about doing this? Should I just use a `pkgs.fetchurl` to get the binaries from the same place as the original repo (I.e. the links in https://github.com/Mexit/MultiOS-USB/tree/master/binaries)? Or should I try to find the equivalent definitions in nixpkgs? Seems like either approach would be somewhat brittle.

Building from source is a priority. Thankfully almost all of the dependencies are packaged (except mountiso).


The shim loader might be acceptable to be imported as a blob for secure boot users? I'd probably add a toggle for it for those who want the blob or not.
