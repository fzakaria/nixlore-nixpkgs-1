From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sat, 22 Nov 2025 05:48:46 +0000
Message-ID: <422272.c3565737114@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3565737114
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A recursion limit just lets us proceed with documentation generation in the face of such a submodule, but it doesn't actually fix that type, and we'll end up generating documentation for N levels of recursive options, which isn't good. 

That was not my original idea. I wanted to abort with a clear error message, that explains how to fix the problem. Rather than having the native "infinite recursion" error. 

Thats the least we should do. Because docs will break downstream. 

Not sure if should do more, as you pointed out it might be "rare" breakages. 
Any foreseeable breakage however should contain actionable messages if feasible.
