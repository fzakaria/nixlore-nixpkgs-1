From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: use latest shapely
Date: Mon, 20 Nov 2023 23:52:43 +0000
Message-ID: <268277.c1819990922@nixpkgs.nixlore.dev>
In-Reply-To: <268277@nixpkgs.nixlore.dev>
References: <268277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268277#issuecomment-1819990922
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the late response. I don't feel confident about upgrading a major version of a dependency, especially when the upstream project has constraints on the version. I also don't think we can rely solely on the unit tests, particularly in a dynamic language like Python. This suggestion should instead be offered to the developers of Kikit (as @jfly mentioned, we've already done that, and they plan to stop using Shapely). Therefore, I suggest we stick with the 1.x.x version.

Regarding the tests, since I'm not a Kikit user, I don't feel confident in creating thorough tests for Kikit. I also believe they should be maintained by the upstream project rather than here. For instance, a new version of Kikit might break the tests, but that could be the desired behavior. It would be challenging to differentiate intentional changes in behavior from potential bugs.

> Maybe @matusf remembers?

Yes, as you mentioned, version 1.8.5 was never packaged by nixpkgs. We selected the latest version in history that satisfied the constraints.

> Perhaps a better solution is to include Shapely 1.8.5 as part of the Shapely package?

Yes, if we decide to upgrade the version of Shapely, I'd prefer to move from 1.8.4 to the 1.8.5 (latest before v2).
