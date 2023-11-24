From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 13:24:33 +0000
Message-ID: <267247.c1825674112@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825674112
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think we'd still want to (try) to link cuda_compat directly to the nixpkgs' apps, because we'd want them to work on vanilla/ubuntu jetsons as well

Good point, I totally forgot that you might use them without NixOS :sweat_smile:.

So, from there, I propose to proceed with the original impure patch idea _à la OpenGL_ (I think I'll still keep a separate setup hook as in the current version, but patch the `rpath` as for `OpenGL` instead), and record somewhere (where would be the better place, documentation-wise?) that in the grand scheme of things we would like to do that purely if one day we get to package the l4t* via Nixpkgs.

Does that sound reasonable to you, @SomeoneSerge ?
