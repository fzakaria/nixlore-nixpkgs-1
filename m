From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fishtape_4: init at 4.1.1
Date: Fri, 11 Dec 2026 02:26:49 +0000
Message-ID: <597024.r6291889854@nixpkgs.nixlore.dev>
In-Reply-To: <597024@nixpkgs.nixlore.dev>
References: <597024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597024#pullrequestreview-6291889854
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211022649.QZGH_bNa4J1zo5er_Xom7HMd2NIRyAHyjHJAMYndF8o@z>

Changes requested.

Hi, thanks for the PR.

A few issues:
- The new file needs to be registered in `pkgs/shells/fish/plugins/default.nix`, otherwise it's not reachable.
- The hash is from the release zip, while the package as written uses `fetchFromGitHub`, so that probably won't match. (The hash can be omitted from the commit message also.)
- The changelog should also be put in the `meta.changelog` attribute of the package.
- The commit subject line should be something like "fishPlugins.fishtape_4: init at 4.1.1" to follow the convention and make the CI happy.
- Any new package added to nixpkgs needs at least one registered maintainer, so you'll need to either add yourself here, or find someone willing to maintain it (as you mentioned you're not a Nix user). (Sadly, I personally no longer have the time to maintain new packages.)
- We also have `fishtape` (at 2.x) and `fishtape_3` currently packaged. If those are no longer in use (I haven't checked), we might as well upgrade those instead of adding a new package.
