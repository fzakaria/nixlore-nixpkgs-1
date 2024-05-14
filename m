From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: 2.8.9 -> 2.12.0
Date: Tue, 14 May 2024 13:14:39 +0000
Message-ID: <310680.c2110212350@nixpkgs.nixlore.dev>
In-Reply-To: <310680@nixpkgs.nixlore.dev>
References: <310680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310680#issuecomment-2110212350
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to trace the issue and from what I understand (not an expert), [the check here](https://github.com/amzn/amzn-drivers/blob/c77d43c7b6cfa1572b9ced44918d660d94252e90/kernel/linux/ena/config/test_defs.sh#L47) should take care of renaming the function at preprocessing time via [this definition here](https://github.com/amzn/amzn-drivers/blob/c77d43c7b6cfa1572b9ced44918d660d94252e90/kernel/linux/ena/kcompat.h#L1158). Unfortunately, during build, as you can see in the build above, the test to check if the kernel has the `ethtool_puts` API function succeeds when it shouldn't have. Makes sense?

UPDATE: I am checking with upstream to see if that should be the case. https://github.com/amzn/amzn-drivers/issues/302
