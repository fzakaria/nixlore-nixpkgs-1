From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: only include used optional dependencies in check
Date: Wed, 01 Jan 2025 14:32:55 +0000
Message-ID: <369859.c2567031999@nixpkgs.nixlore.dev>
In-Reply-To: <369859@nixpkgs.nixlore.dev>
References: <369859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369859#issuecomment-2567031999
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AIUI this makes it so that everyone uses a customized package and therefore can't rely on the cached package.

I think most people should still get a cached package since `matrix-synapse` is still built by Hydra, with a modified unwrapped package internally. But it's a pretty odd fix regardless. Especially since we're trying to fix an issue in synapse that absolutely isn't a synapse problem.

From what I understood, pysaml2 has not only tests broken, after a quick look it seems as if the functionality would be degraded with current pyopenssl (correct me if I'm wrong), so skipping the tests is not an option.

So my suggestion would be to
* mark pysaml2 as broken for the time being
* only add pkgs to `nativeCheckInputs` in `matrix-synapse-unwrapped` that aren't broken.
* fail hard when trying to add pysaml2 to the synapse wrapper.

Does that make sense?
