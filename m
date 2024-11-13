From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix build on 32 bit platforms
Date: Wed, 13 Nov 2024 17:24:29 +0000
Message-ID: <354842.c2474274268@nixpkgs.nixlore.dev>
In-Reply-To: <354842@nixpkgs.nixlore.dev>
References: <354842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354842#issuecomment-2474274268
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share the output of the test failure? The test is supposed to skip if the platform doesn't have y2k38 support: https://github.com/nodejs/node/blob/428c3fd31b86706bb6987f7ae1b1ac398eb343cb/test/parallel/test-fs-utimes-y2K38.js#L19-L21 https://github.com/nodejs/node/blob/428c3fd31b86706bb6987f7ae1b1ac398eb343cb/test/parallel/test-fs-utimes-y2K38.js#L29-L31

A more interesting fix would be to fix those checks if they are insufficient or making wrong assumptions (I don't have a 32-bit platform to test that myself)
