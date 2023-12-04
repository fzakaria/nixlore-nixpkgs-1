From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.52.0-01 -> 3.62.0-01
Date: Mon, 04 Dec 2023 15:52:14 +0000
Message-ID: <271120.c1838934506@nixpkgs.nixlore.dev>
In-Reply-To: <271120@nixpkgs.nixlore.dev>
References: <271120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271120#issuecomment-1838934506
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a blocker for this PR, but the reasoning to avoid automating it is IMHO poor. Also updating a binary package is only "one operation" (clone nixpkgs, zero out the hash, update the version, run the build, copy-paste the updated hash), but when there are 80k packages to regularly update, having it automated makes sense, especially as there's a bot that does it. Nexus shouldn't be an exception.

To update the `yarn.lock`, it looks like to me that:

1. `git`, `node` and `yarn` must be at a minimum present
2. the correct version of the nexus source to be cloned in a folder
3. `cd` in that folder
4. run `yarn` / `yarn install` there
5. copy the resulting `yarn.lock` in the right dir in nixpkgs

If you have a look at other update scripts, you see they take similar steps in doing custom update processes.

Also related to the `yarn.lock`: how do we ensure the generated one is equivalent / compatible with the official v2? Is there some form of automated test that can be run?
