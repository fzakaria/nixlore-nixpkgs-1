From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] testers.hasPkgConfigModules: add optional version check
Date: Mon, 29 Apr 2024 16:05:33 +0000
Message-ID: <307770.c2083125469@nixpkgs.nixlore.dev>
In-Reply-To: <307770@nixpkgs.nixlore.dev>
References: <307770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307770#issuecomment-2083125469
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it'd be fine to put the check in the existing function - sort of; does need a rename then, but that's all.

Which existing function?  There's both `hasPkgConfigModules`, and `testMetaPkgConfig` which wraps the former in another layer of `runCommand` for some reason.

> Usually, small functions are good, but derivations do have some overhead, such as extra substituter queries.

Absolutely.  My preference would also be to have that in `testMetaPkgConfig`... but there exist drvs like `mir` which already use the tester and would fail the new check.
I guess it would be possible to put it in `hasPkgConfigModules`, since it has an attrset parameter.
