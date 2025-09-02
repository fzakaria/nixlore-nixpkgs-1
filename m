From: "HeroBrine1st" <HeroBrine1st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kata-runtime: networking fails silently
Date: Tue, 02 Sep 2025 11:47:44 +0000
Message-ID: <420414.c3244984224@nixpkgs.nixlore.dev>
In-Reply-To: <420414@nixpkgs.nixlore.dev>
References: <420414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420414#issuecomment-3244984224
X-GitHub-Login: HeroBrine1st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a docker issue and is not a nixpkgs issue, and shouid be upstreamed to kata-containers.

The reason why network is not enabled is because [docker connects network before starting](https://github.com/moby/moby/issues/47626#issuecomment-3012151559) (do not confuse with creating) the container. In that case, kata-containers does not know about any network, and acts like container has no network. This is intended as otherwise this issue will be titled "kata-runtime: connecting containers to network requires recreation".

Kubernetes likely does not support dynamic network connectivity (without pod/container recreation) and as such does provide kata-runtime with required data before VM creation.

So, kata-containers needs a way to listen on connections and disconnections. It is actually tracked: https://github.com/kata-containers/kata-containers/issues/7040, and successfully implemented: https://github.com/kata-containers/kata-containers/pull/7648. I have updated the patch to 3.16.0 and written working setup at https://github.com/HeroBrine1st/flake/commit/c13d8becf887a85b2954eb58aab44a26b724e8dd (though you won't need a hack to patch outside the sourceRoot, so remove the patch to tests and use -p3). I simply don't know why such vital PR was ignored and closed!

Please note that **my change is not audited by me or anyone else and may increase attack surface**. I only quickly read the code to understand what I execute.

I'm gonna propose those changes again, this time adding required Co-authored-by and Signed-off-by as those were the last requirements of the PR. I currently can't do anything beyond that as I'm not familiar with Go.

Another workaround is downgrading docker to 27. In my case it is not possible because docker 28 fixes unrelated CDI issue.

--- 

I have also noticed that all issues related to this problem are opened in between of april-may 2025 and today. This may suggest the following:

- Downgrading kata-runtime or docker solves the issue (note that docker 28 is released in february)
- Docker 28 is used widely enough only since april-may 2025

Both hypotheses are somewhat improbable but I'm leaning towards second one.
