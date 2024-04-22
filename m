From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add a name option to all systemd units
Date: Mon, 22 Apr 2024 18:46:22 +0000
Message-ID: <297726.c2070619964@nixpkgs.nixlore.dev>
In-Reply-To: <297726@nixpkgs.nixlore.dev>
References: <297726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297726#issuecomment-2070619964
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, exactly as @aanderse says, the idea is to be able to avoid the strings that we use currently to specify dependencies and orderings, because that's pretty error-prone, and you need to remember this and rely on grep to change all references whenever a unit gets renamed. 

With this name attribute, we can detect such things at eval time, and avoid losing time over silly typos.
