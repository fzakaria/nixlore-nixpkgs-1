From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default java version in nixpkgs is EOL and insecure.
Date: Sat, 03 Feb 2024 21:00:12 +0000
Message-ID: <280901.c1925454058@nixpkgs.nixlore.dev>
In-Reply-To: <280901@nixpkgs.nixlore.dev>
References: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901#issuecomment-1925454058
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are many versions to keep track: all LTS versions (8, 11, 17 and 21), whatever versions that are not LTS but still have updates, and also mark as EOL deprecated versions.

Since we are already having this talk, I think considering the current situation maybe we should just mark all non-latest LTS versions as insecure. Something like `meta.knownVulnerabilities = [ "nixpkgs has no active maintainer for Java so only the latest LTS version is supported" ];`.

This way, at least every user will be aware they're using packages that are not up to date, and should someone interested in improving the situation come we can remove this warning.

And also, it means that we only need to support one version, that for now would be JDK21.
