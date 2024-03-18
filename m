From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:38:59 +0000
Message-ID: <296856.c2003342337@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003342337
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, when using mkYarnPackage within nixpkgs, the packageJSON must be set to a in-tree copy of the package.json, otherwise it will attempt to import the package.json from the src to set the package name, version and other inputs, which results in IFD.
