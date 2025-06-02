From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Mon, 02 Jun 2025 20:51:38 +0000
Message-ID: <412763.c2932446358@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2932446358
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with some further experimentation, you can control the CPU microarchitechture via the `-C target-cpu` Rust flag, and this is the preferred way of specifying a micro architecture for a specific CPU architecture, as [explored in this blog post](https://www.nickwilcox.com/blog/target_cpu_vs_target_feature/).

Figuring out how to integrate this with the current options I think makes the most sense.
