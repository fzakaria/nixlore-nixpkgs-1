From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 13:05:57 +0000
Message-ID: <365057.r2524049569@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#pullrequestreview-2524049569
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not sure this approach is correct. `useLLVM` is indeed a confusing mess that couples a bunch of things we probably don’t want to couple together, and that causes issues for Darwin. However, if we split it up – which I agree is a good idea – then what remaining meaning does `toolchain` have? If it represents things like use of `libunwind`, those should also be split up into their own fields. If, however, `toolchain` is just a convenience to set all the other variables as https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2544024902 suggests, then it’s definitely incorrect for packages to be conditioning on its value – as by definition, a different `toolchain` value should have no meaning if all the other values are the same, and packages should instead condition on exactly what part of the platform they care about, which is the hard part of splitting up `useLLVM`.
