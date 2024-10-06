From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: rustls -> native-tls
Date: Sun, 06 Oct 2024 21:34:01 +0000
Message-ID: <346497.c2395593266@nixpkgs.nixlore.dev>
In-Reply-To: <346497@nixpkgs.nixlore.dev>
References: <346497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346497#issuecomment-2395593266
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like Rustls is the upstream default and what they build their own releases with. I think sticking with the memory‐safe implementation makes more sense without a strong reason to diverge from that.

I do not think it's fair to call rustls memory safe, it depends on the [ring crate](https://github.com/briansmith/ring) which is largely ASM on x86_64 for performance reasons.

The rationale is that the binary sizes are substantially smaller with libssl, which is almost always already on the system since nix itself links it.  Measurements are in the original post.
