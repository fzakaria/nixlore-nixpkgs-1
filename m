From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Thu, 20 Feb 2025 15:26:00 +0000
Message-ID: <382884.c2671835791@nixpkgs.nixlore.dev>
In-Reply-To: <382884@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#issuecomment-2671835791
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the same container on another machine and it works. The issue was that the CPU of the machine of my first test was too old for the version of libvips vendored with the newer sharp dependency of zipline v4 (https://github.com/lovell/sharp/issues/2723).

Fixed by using libvips from nixpkgs instead, eg. https://github.com/jbgi/nixpkgs/commit/b1162cad81bbb399fd5d12f825ce65f6e849bea4
(same way it was done in https://github.com/NixOS/nixpkgs/pull/328976)

Could you include this change in this PR?
