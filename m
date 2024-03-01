From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.apsimx: fixed build
Date: Fri, 01 Mar 2024 23:57:42 +0000
Message-ID: <289818.c1974098823@nixpkgs.nixlore.dev>
In-Reply-To: <289818@nixpkgs.nixlore.dev>
References: <289818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289818#issuecomment-1974098823
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting this, looks like an external piece of software is needed: https://www.apsim.info/download-apsim/
the R package is an interface to this. And it doesn't look like this offers a free download. I moved `pkgs.which` from nativeBuildInputs to BuildInputs, so at least `which` finds Mono when it starts, but the package still complains that APSIM is not found (obviously). I don't think we can really fix that, since APSIM requires at least registration for downloading: https://www.apsim.info/download-apsim/general-use/ and I don't really wanna go through these hoops :D
