From: "edouard-lopez" <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fishtape_4: init at 4.1.1
Date: Fri, 11 Dec 2026 12:58:58 +0000
Message-ID: <597024.c7621232267@nixpkgs.nixlore.dev>
In-Reply-To: <597024@nixpkgs.nixlore.dev>
References: <597024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597024#issuecomment-7621232267
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211125858.3M9HdjaoqaxZ6eYb5jUNNqGcoXXCuwrIqrTzj2IFAFM@z>

@pacien I added myself as maintainer

- [x] The new file needs to be registered in pkgs/shells/fish/plugins/default.nix, otherwise it's not reachable.
- [x] The hash is from the release zip, while the package as written uses fetchFromGitHub, so that probably won't match. (The hash can be omitted from the commit message also.)
- [x] The changelog should also be put in the meta.changelog attribute of the package.
  * used `"https://github.com/jorgebucaran/fishtape/releases/tag/${finalAttrs.src.tag}";`
- [x] The commit subject line should be something like "fishPlugins.fishtape_4: init at 4.1.1" to follow the convention and make the CI happy.
- [x] Any new package added to nixpkgs needs at least one registered maintainer, so you'll need to either add yourself here, or find someone willing to maintain it (as you mentioned you're not a Nix user). (Sadly, I personally no longer have the time to maintain new packages.)
  * **added myself as maintainer** I already maintain [docker-fish](https://github.com/pure-fish/docker-fish), [pure](https://github.com/pure-fish/pure/) and [lesspass](https://github.com/lesspass/lesspass/)
- [x] We also have fishtape (at 2.x) and fishtape_3 currently packaged. If those are no longer in use (I haven't checked), we might as well upgrade those instead of adding a new package.
  * [`done`](https://github.com/franciscolourenco/done), [`humantime-fish`](https://github.com/jorgebucaran/humantime.fish) use 2.x, and [`pure`](https://github.com/pure-fish/pure/) (I already have a [PR to migrate to 4.x](https://github.com/pure-fish/pure/pull/437)) and [`fzf-fish`](https://github.com/PatrickF1/fzf.fish) use 3.x. The card above asks you to choose.
