From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsa-ucm-conf: fix hardcoded FHS paths
Date: Sun, 05 Jan 2025 19:05:56 +0000
Message-ID: <371108.c2571721810@nixpkgs.nixlore.dev>
In-Reply-To: <371108@nixpkgs.nixlore.dev>
References: <371108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371108#issuecomment-2571721810
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol re https://github.com/NixOS/nixpkgs/pull/371100#issuecomment-2571601054 What happened there is that your PR contained commits from master that weren't in staging yet, and when you changed the merge base from master to staging a bot detects those commits and asks for a review of everyone who is a relevant owner for anything touched by any of those commits. It's a bit of a bug in the CI automation of nixpkgs if you ask me but it only goes wrong once every ~3mo, so for now people just seem to live with it :) 

The nixpkgs way to change base is to first rebase your new commits onto $(git merge-base upstream/{master,staging}), force push that, _then_ change the PR target in github. Finally, if you wish, rebase your changes back on top of the latest commit of master or staging, if that makes you happy.
