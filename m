From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlib-bin` does not work with `cudaSupport` due to CUDA version mismatch
Date: Mon, 25 Mar 2024 11:54:00 +0000
Message-ID: <284861.c2017834257@nixpkgs.nixlore.dev>
In-Reply-To: <284861@nixpkgs.nixlore.dev>
References: <284861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284861#issuecomment-2017834257
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's broken again; wheel needs Cuda >= 12.3, but build file installs 12.2

![image](https://github.com/NixOS/nixpkgs/assets/56633622/587d3487-538d-4412-bd8a-5169e51c1651)

Edit:
- updating cudaversion breaks cudnn version limits; and then breaks cusparse build dependency of jax on run.
- easiest is to go back to jaxlib version 4.23 (#286948)
