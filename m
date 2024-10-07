From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.4.3 -> 1.14.5
Date: Mon, 07 Oct 2024 04:44:30 +0000
Message-ID: <345946.c2395886647@nixpkgs.nixlore.dev>
In-Reply-To: <345946@nixpkgs.nixlore.dev>
References: <345946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345946#issuecomment-2395886647
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hdf is not a direct dependency of paperless, those pinging me here is kinda missing the point.
> 
> What package in the dependency chain to paperless is failing? Where are the logs for that?

Yea you are right, understanding the relation of this new failure to the update is not trivial. However because this PR is targeting `staging` and `staging` seems a bit broken at the moment, we will either have to ask @markuskowa for the build logs of these 4 packages, or if you are impatient, you can `curl -L --silent https://github.com/NixOS/nixpkgs/pull/345946.patch` this PR on branch `master` and try to build it. Without doing it myself, I can only say that the build chain is `hdf5 -> opencv -> python312Packages.pillow-heif -> python312Packages.ocrmypdf -> paperless-ngx`. And only `paperless-ngx` is failing...

I'm pretty sure that for the other packages they are the only ones in the build chain that fail, and indeed it would be nice if @markuskowa could locate the build log of those.
