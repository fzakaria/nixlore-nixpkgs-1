From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: add shell completion support
Date: Wed, 18 Sep 2024 21:57:50 +0000
Message-ID: <342805.c2359476266@nixpkgs.nixlore.dev>
In-Reply-To: <342805@nixpkgs.nixlore.dev>
References: <342805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342805#issuecomment-2359476266
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be fine. Kubecolor does depend on kubectl to be installed anyways. And the completion script ultimately run `kubecolor __complete "$@"` anyways, which just gets redirected to `kubectl __complete "1@"`, where the actual completion logic happens.

This means that even if you override `KUBECTL_COMMAND=oc` (one of kubecolors env vars) then it would complete using `oc __complete "$@"` automatically, even though the completions were technically registered using kubectl
