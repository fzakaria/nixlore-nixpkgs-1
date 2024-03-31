From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] refind: add runtime dependencies
Date: Sun, 31 Mar 2024 16:28:53 +0000
Message-ID: <294997.c2028814937@nixpkgs.nixlore.dev>
In-Reply-To: <294997@nixpkgs.nixlore.dev>
References: <294997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294997#issuecomment-2028814937
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, @chewblacka : Just a heads up, this broke cross building iso images, because sbsigntool doesn't cross compile. The correct solution here would be to fix sbsigntool cross, but it is packaged pretty weirdly, which makes it hard. Relevant issue here: https://github.com/NixOS/nixpkgs/issues/300071

At least from my perspective, cross building iso images is pretty important, so we may need to remove the sbsigntool runtime dependency.
