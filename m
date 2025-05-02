From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sbcl: 2.5.2 -> 2.5.4
Date: Fri, 02 May 2025 18:05:37 +0000
Message-ID: <394767.c2847803008@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767#issuecomment-2847803008
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair although that feels like an argument for why you'd want to pin one version vs another as a _consumer_ of nixpkgs. Based on nothing but intuition so this might be wrong: keeping older versions of a derivation in nixpkgs itself seems like it's based only on the release cadence of the upstream package itself. It makes sense to keep supporting a previous major of nodejs for a while because it's considered LTS and actively supported upstream. Afaik SBCL doesn't do this with patch versions. (They also don't do it with minors / majors I guess, but if anything that'd be an argument against keeping _any_ old versions around unless explicitly needed by another derivation.)

Example: `go_1_20` was removed when upstream deprecated the `1.20.*` branch.
