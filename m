From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sun, 03 Nov 2024 16:31:26 +0000
Message-ID: <353086.c2453487533@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#issuecomment-2453487533
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I don't understand is: why did you create two MetaPackages with the exact same content (sqlcipher3-binary and sqlcipher3-wheels)

Because all 3 are effectively the same package, the later two are just distributed as binary wheels on pypi. As we are building the package from source anyway in nixpkgs, and one of the outputs is a wheel, we just reuse that. And update metadata to match the name, so things which depend on `sqlcipher3-wheels` instead of `sqlcipher3` build without further patching.

Does that make sense?

> Worked flawlessly! Now my backup routine is complete again after moving to nixOS :)

Great to hear! Then you could push those commits to your branch and undraft the PR?
