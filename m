From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-cmd: init at 0.17.4
Date: Wed, 28 Feb 2024 08:40:07 +0000
Message-ID: <291665.c1968483248@nixpkgs.nixlore.dev>
In-Reply-To: <291665@nixpkgs.nixlore.dev>
References: <291665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291665#issuecomment-1968483248
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please find below a few suggestions how the proposed changes can be improved to better match current nixpkgs best practices.

Thanks for the review @afh, much appreciated.

I've switched out the use of `pname` with a string as suggested, but alas your suggestion of using `finalAttrs` resulted in a error:

`error: value is a function while a set was expected`

I grep'd through a little over 1.1k uses of `buildRustPackage` and found none of them use `finalAttrs`, virtually all of them just use `rec`. So I've just left that in place.
