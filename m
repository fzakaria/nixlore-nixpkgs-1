From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 07:15:05 +0000
Message-ID: <374921.c2601587639@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2601587639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example if you add the backport label to a random PR that only touches `pkgs`, as soon as the labeler CI triggers will it now remove the label?

Right, very good catch. We use `sync-labels: true` for that. Going through the docs, I think the only option for us is to call the labeler action twice, once with sync-labels, once without - and store the configuration for both in different files.
