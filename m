From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Tue, 19 Aug 2025 01:41:21 +0000
Message-ID: <417062.r3130400927@nixpkgs.nixlore.dev>
In-Reply-To: <417062@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#pullrequestreview-3130400927
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this looks good to me. The number of patches is a bit high for my taste, but it's subjective and whoever will actually merge the PR could clarify if it's ok as-is.

One question I have is why we do `withGpu = false` by default, and whether perhaps it should be the other way around - default to support GPU emulation. Otherwise all consumers (e.g. podman) will have to explicitly request it, and I'm not sure it's worth a burden. What's the drawback of enabling GPU=1 by default?
