From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunodo-cli: init at 0.10.3
Date: Fri, 29 Dec 2023 11:34:57 +0000
Message-ID: <275674.c1871975932@nixpkgs.nixlore.dev>
In-Reply-To: <275674@nixpkgs.nixlore.dev>
References: <275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275674#issuecomment-1871975932
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've tried using `mkYarnPackage` but I had problems since some dependencies are subdirectories (I had to set the `packageResolutions` argument) and cannot be built in the derivation returned by `mkYarnPackage` because building them requires internet. They could be patched but I fear it could be quite time consuming.

Also IIRC I was getting a resolution error by yarn because some of these dependencies in subdirectories shared the different versions of the same dependencies, and this was somehow not contemplated by `mkYarnPackage` (to my understanding). A solution could be to package these dependencies as separate `mkYarnPackage`/`buildNpmPackage` derivations probably.

To my understanding `nodeEnv.buildNodePackage` (automatically added to `node-packages.nix`) simply works because it doesn't build anything and simply fetches the already built npm package from npm. What if manually use `buildNodePackage` instead?
I really don't have time patch (and maintain patches) of everything.
