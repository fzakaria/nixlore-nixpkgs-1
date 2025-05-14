From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Wed, 14 May 2025 19:02:47 +0000
Message-ID: <404775.c2881245852@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2881245852
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `makeBinaryWrapper` doesn't accept `--run` and will fail if receiving one during build.

https://github.com/NixOS/nixpkgs/blob/85bcef8c38e9c27918d64efd6a1e4a88b907e317/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh#L97-L183

Given the comment, I agree with the approach to use `makeBinaryWrapper` in Darwin. Still, we should at least make sure that Firefox and dependent packages are built and tested on Darwin.
