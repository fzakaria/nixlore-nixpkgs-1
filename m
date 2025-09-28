From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sun, 28 Sep 2025 14:28:54 +0000
Message-ID: <334680.c3343559690@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3343559690
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth since we need to move `optional` itself out of `mkField` 
Should we use `mkOption` instead ? (Would reduce the amount of things added, and avoid adding a new term)

But this also requires handling of  `readOnly` and `apply`

Those are handled by `evalOptionValue` not sure if we want that. We could probably also use `mergeModules` (or `evalOptionValue` or handle everything ourselves in the `merge` function of the record type?

Or we could explicitly exclude the apply and readonly features? I would expect at least readOnly to remain supported?
