From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 10 Oct 2025 15:59:49 +0000
Message-ID: <380731.c3390932282@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3390932282
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I proposed to use `tempfs` instead of `yes` for the `ProtectHome` attribute.

This would still lead to the service reporting 0 disk usage for the home directories, right? The `tmpfs` option just mounts a freshly created empty tmpfs over `/home`.

> A possibility is also to make it `read-only`, but I am not sure how much it would differ from not enabling the option at all.

[Upstream seems to suggest that this is the intended way to do it](https://github.com/henrygd/beszel/blob/dbf3f942476c6a24e189ae9d524511346caa9285/supplemental/debian/beszel-agent.service#L19)
