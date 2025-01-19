From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (part 3)
Date: Sun, 19 Jan 2025 12:49:22 +0000
Message-ID: <373659.r2560997438@nixpkgs.nixlore.dev>
In-Reply-To: <373659@nixpkgs.nixlore.dev>
References: <373659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373659#pullrequestreview-2560997438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to rebase on a merge-base between staging and master again, after the latest staging-next iteration merged, with much fewer builds. Hopefully this will not have a merge conflict again, let's see.

Some packages need manual testing, because they are not caught by the test command in the PR description:
- cmake has a darwin condition - confirmed the patch indeed builds fine there
- iniparser needs a doCheck=true override - confirmed it works.
- patchPpdFilesHook needs to test the passthrough tests - confirmed they pass.
