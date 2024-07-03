From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Wed, 03 Jul 2024 13:30:50 +0000
Message-ID: <323788.c2206085825@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2206085825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the release @EricLBuehler.
I will have to find a way around the new `plotly_kaleido` dependency [build script](https://github.com/plotly/plotly.rs/blob/0.9.0/plotly_kaleido/build.rs). Indeed, it involves downloading a binary from GitHub and putting it in `~/.config/kaleido`. This is failing within the sandbox for two reasons:
- Internet access is not available
- Writing to a path such as `~/.config/kaleido` is not possible. (We could temporarily create a fake home to let the script operate, but we would need to move the binary to somewhere else).
