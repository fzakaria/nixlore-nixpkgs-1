From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run container jobs using `services.github-runners`
Date: Thu, 25 Apr 2024 17:36:50 +0000
Message-ID: <306373.c2077813434@nixpkgs.nixlore.dev>
In-Reply-To: <306373@nixpkgs.nixlore.dev>
References: <306373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306373#issuecomment-2077813434
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not just the loader, but potentially all runtime dependencies of the chosen Node.js.

I think the right solution would be to configure GitHub runners on NixOS to mount the runtime closure of Node.js (not the full `/nix` dir, as that seems like too much) using the instructions here:

https://docs.github.com/en/actions/hosting-your-own-runners/managing-self-hosted-runners/customizing-the-containers-used-by-jobs

tl;dr from the docs: it looks like we need to set the `ACTIONS_RUNNER_CONTAINER_HOOKS` environment variable for the runner to point to an `index.js` where we define a `prepare_job` script, and the script should define `jobContainer.systemMountVolumes` to mount the paths we need.
