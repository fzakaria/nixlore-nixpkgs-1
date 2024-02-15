From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Thu, 15 Feb 2024 08:25:24 +0000
Message-ID: <284235.c1945581641@nixpkgs.nixlore.dev>
In-Reply-To: <284235@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#issuecomment-1945581641
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda buildNpmPackage is completely unreasonable for this application:

1. upstream doesn’t publish Git tags or anything to grab onto for versions (Microsoft npm is the source of truth)
2. `dependencies` are missing as the upstream repo build to publish the output to Microsoft npm not so much as a npm package (not a library) but as a distribution method for a pre-built script
3. if trying to replicate what that script is doing, one would need to fix `spago` & that right now the PureScript ecosystem building is reliant on the network
4. reusing the existing `nodeEnv` eliminates the duplication of code into my own `stdenvNoCC.mkDerivation`
5. if I’m expected to try to do any of the above, I’m not interested in trying to be a maintainer of specific hashes without tags/releases or trying to make the entire PureScript ecosystem ‘work’ for nixpkgs to build from scratch as this is way out of scope

As for existing build error, I don’t yet know what this new folder layout does or is for. This is quite inconvenient when just trying to get a prebuilt Node.js script with no dependencies in.
