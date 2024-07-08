From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.bitsandbytes
Date: Mon, 08 Jul 2024 19:44:44 +0000
Message-ID: <325609.c2215048661@nixpkgs.nixlore.dev>
In-Reply-To: <325609@nixpkgs.nixlore.dev>
References: <325609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325609#issuecomment-2215048661
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the above output is related to 530d5769d57e88bde975c5fefb9ecfcddba89742

that commit modifies or creates the `triton.common.build` module referenced above. I'm rebuilding setting the `_build` to `None` and `cuda_include_dir` to `[]` to see if having dummy definitions solves the problem. Unfortunately it's slow going as it requires a full pytorch rebuild to see if it repaired bitsandbytes.
