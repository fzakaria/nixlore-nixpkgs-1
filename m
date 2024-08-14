From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.2+k3s2 -> 1.30.3+k3s1
Date: Wed, 14 Aug 2024 14:44:58 +0000
Message-ID: <334425.c2289013719@nixpkgs.nixlore.dev>
In-Reply-To: <334425@nixpkgs.nixlore.dev>
References: <334425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334425#issuecomment-2289013719
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build the package and all tests pass locally, however, at least the `airgap-images` test seems to run in a timeout with ofborg. Do you think the timeout (60s for importing the images) is too low for ofborg?
> 
> I could raise the timeout or remove it entirely in a follow up PR.

I would raise it slightly rather than remove. Don't want to eat ofBorg resources if we accidentally introduce another issue that causes it to hang in the future. My gut says raise it an extra 30-60 seconds and see how it does on future PRs.
