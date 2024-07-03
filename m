From: "EricLBuehler" <EricLBuehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.1.18 -> 0.3.0
Date: Wed, 03 Jul 2024 13:46:50 +0000
Message-ID: <323788.c2206119836@nixpkgs.nixlore.dev>
In-Reply-To: <323788@nixpkgs.nixlore.dev>
References: <323788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2206119836
X-GitHub-Login: EricLBuehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will have to find a way around the new plotly_kaleido dependency [build script](https://github.com/plotly/plotly.rs/blob/0.9.0/plotly_kaleido/build.rs). Indeed, it involves downloading a binary from GitHub and putting it in ~/.config/kaleido. This is failing within the sandbox for two reasons:

Ah, ok. Perhaps a solution would be to put `plotly` behind a (default on) feature flag, and here you can set default to false and enable the features you want? Is that something that can be done here?
