From: "yanghuaxuan" <yanghuaxuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cocotb: marked as broken on aarch64-darwin due to missing ghdl dependency
Date: Fri, 03 Apr 2026 04:26:12 +0000
Message-ID: <385137.c4181812662@nixpkgs.nixlore.dev>
In-Reply-To: <385137@nixpkgs.nixlore.dev>
References: <385137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385137#issuecomment-4181812662
X-GitHub-Login: yanghuaxuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the same issue as well on Asahi Linux (aarch64-linux). I can confirm the issue was due to to the Cocotb Python package depending on the ghdl package, which does not seem to build or install correctly on ARM Linux. 

It's very unfortunate that Cocotb is considered broken on these systems just because the ghdl dependency is broken, as it works perfectly fine on pure Verilog workflows. For my project, I ended up modifying the Nix package a bit to strip out the ghdl dependency, and Cocotb works perfectly fine.  Here's a quick [gist](https://gist.github.com/yanghuaxuan/c9e33072af7c4da4eb4317a11b306962) of it
