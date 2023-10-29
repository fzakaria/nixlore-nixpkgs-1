From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.anything: fix merge for stringCoercibleSet
Date: Sun, 29 Oct 2023 07:31:43 +0000
Message-ID: <262570.c1784022318@nixpkgs.nixlore.dev>
In-Reply-To: <262570@nixpkgs.nixlore.dev>
References: <262570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262570#issuecomment-1784022318
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generic equality doesn't exist, so let's manage expectations. I'll try to say things that need to be said, but it's not going to be very helpful (:

Wild idea: ignore the unspecified parts. In merging, filter out everything that isn't part of the specified interface. Works for multi-drv packages (`{ outputs }` + attributes referred to by `outputs`).

Problem is of course that this is about `types.anything`, which is, of course, the worst type (after `types.enum []`, which is actually really cool, being an identity).

`types.package` is a little weird. Maybe it could at least do the multi-drv-style check?

Did I say don't use `types.anything`? I should have started with that.
