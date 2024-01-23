From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-docker doesn't work as expected for multi-arch images
Date: Tue, 23 Jan 2024 05:43:36 +0000
Message-ID: <283098.c1905330778@nixpkgs.nixlore.dev>
In-Reply-To: <283098@nixpkgs.nixlore.dev>
References: <283098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283098#issuecomment-1905330778
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more details that I could find while investigating this: https://github.com/containers/skopeo/issues/1554 and https://github.com/containers/skopeo/issues/1075

It looks like a fix should be to run `skopeo inspect --raw` and from there grab the digest for the manifest which has the proper `os` and `arch` passed to `nix-prefetch-docker`.
