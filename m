From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.1 -> 18.2.4
Date: Thu, 08 Aug 2024 11:55:07 +0000
Message-ID: <330226.c2275637124@nixpkgs.nixlore.dev>
In-Reply-To: <330226@nixpkgs.nixlore.dev>
References: <330226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2275637124
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also suspect that this test step is wrong, and may always have been wrong:
> 
> I think there's a few oddnesses from back then, but the pool deletion really should fail unless `mon_allow_pool_deletion` is enabled. Perhaps it would be clearer if there was also a test step that must succeed for:
> 
> ```
> ceph tell mon.* injectargs '--mon-allow-pool-delete=true'
> ceph osd pool delete aio-other-test aio-other-test --yes-i-really-really-mean-it
> ```

It would've made sense to add a successful deletion to the test too, that I agree with. But as I wrote in https://github.com/NixOS/nixpkgs/pull/35299#issuecomment-2275609792, the mustFail steps was added for completeness. They can definitively be removed, or the step that @srhb suggested be added to make it actually complete.
