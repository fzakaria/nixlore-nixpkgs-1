From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Wed, 10 Jul 2024 21:52:17 +0000
Message-ID: <325527.c2221592761@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2221592761
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At one stage I got github rate limit errors, but after the build. Was going to post here but thought it probably not darwin specific. And it stopped happening. But now I am reconsidering. The error was (I still have it on screen):
```
 $ pulumi import --from terraform ddd
E0709 11:27:14.169900   88490 log.go:91] GitHub rate limit exceeded for https://api.github.com/repos/pulumi/pulumi-converter-terraform/releases/latest, try again in 7m51.830125s. You can set GITHUB_TOKEN to make an authenticated request with a higher rate limit.
error: load converter plugin: install "terraform": could not find latest version for provider terraform: rate limit exceeded: 403 HTTP error fetching plugin from https://api.github.com/repos/pulumi/pulumi-converter-terraform/releases/latest
```
I imagine the reason I got rate limited here is because I just finished doing the build.

I was so close to setting up the `GITHUB_TOKEN` as advised when it started working.

My other theory was I would be able to avoid these if I added the following to my git config to tell it to use ssh instead of https:
```
[url "ssh://git@github.com/"]
        insteadOf = "https://github.com/"
```
But of course this won't help if there are rate limit errors happening during the build.

This was also a curious error, but I think this one was 100% my fault (you convert from terraform using the import command not the convert command). But sure as hell was confusing that github responded with 401 not 404 - the actual error was a not found error.
```
$ pulumi convert --from terraform --language go -C ~/tree/ea/infra/terra/roots/sfp/muspelheim/ --out .
Converting from terraform...
Downloading provider: terraform
warning: /Users/brmay/tree/ea/infra/terra/roots/sfp/muspelheim/gitlab.tf:11,1-39: Failed to get provider info; Failed to get provider info for "terraform_remote_state": could not find mapping information for provider terraform; try installing a pulumi plugin that supports this terraform provider
error: <nil>: Error accessing remote module registry; Failed to retrieve available versions for gitlab.ea.com/cloudcell/cidr4/aws: error looking up module versions: 401 Unauthorized
error: conversion failed
```
