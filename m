From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] icu: use upstream icu (again) on Darwin
Date: Wed, 19 Feb 2025 13:38:31 +0000
Message-ID: <383155.c2668684561@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155#issuecomment-2668684561
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I opted to keep the C++ API changes for now since they should be harmless. No binary distribution should be using the C++ API and linking the system ICU. The API is not stable (hence why packages that use it need to target specific versions). The C API is, which is what this package is really meant to support (should those commits are also be reverted).
