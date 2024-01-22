From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Mon, 22 Jan 2024 17:20:01 +0000
Message-ID: <281236.r1836981733@nixpkgs.nixlore.dev>
In-Reply-To: <281236@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#pullrequestreview-1836981733
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just move forward in this PR, IMO. Tested locally on my system.

Looks good to me, I think it just needs a mention in the release notes as the module changes are breaking.

A nit, doesn't need to be addressed in this PR, but I thought it would be nice to remove the backend->frontend dependency and add some glue to pass in the correct frontend path at runtime.

It could speed up builds, and it would also speed up running the update script as it currently needs to build the frontend just to build backend.fetch-deps. Also makes patching the frontend less burdensome.
