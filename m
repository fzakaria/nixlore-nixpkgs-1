From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 17:40:12 +0000
Message-ID: <293034.c1975240971@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034#issuecomment-1975240971
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A syntax like this seems quite feasible. Wdyt?

Assuming that `credentialFiles` in `systemd.services` refers to the systemd credential feature, how should cases look like where using that isn't feasible (an example might be Hydra where the config parser doesn't support env vars and absolute paths to include and multiple units read the same file, i.e. `hydra-queue-runner.service` & `hydra-evaluator.service` among others).

What's the benefit of `mkPlaceholders` over our solution? I don't see how we should replace e.g. `session.magicCookie` with the secret value at runtime then.

> This looks a bit like @talyz's #179471, which unfortunately fell through the cracks after an initial review

One idea we had was to make the placeholder mechanism a "higher-order" format type, i.e. `formats.withPlaceholders formats.json`, that would also save us a lot of duplication the other PR has. Didn't implement that yet to get a usable prototype ready so we can discuss how to proceed and if there are fundamental problems.
