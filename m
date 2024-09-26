From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Thu, 26 Sep 2024 03:44:01 +0000
Message-ID: <343383.c2375804671@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2375804671
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or now that I think about it's probably better to keep the update steps in the python package as well just in case and only change the version pinning that was in place. Let me know I can change it back if you think it's better that way.

@humemm I think we should do something like this:

1. (optional) Move update.sh into playwright module
2. Modify update.sh to get driver_version from playwright-python but bump it to the latest patch version
3. Use latest patch version to upgrade playwright

The rest of the script should be the same, it should update both packages but use latest patch version for playwright.
