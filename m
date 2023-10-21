From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: make validation check a non blocking process
Date: Sat, 21 Oct 2023 08:46:59 +0000
Message-ID: <262388.c1773721603@nixpkgs.nixlore.dev>
In-Reply-To: <262388@nixpkgs.nixlore.dev>
References: <262388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262388#issuecomment-1773721603
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the PR and added a new attribute to the PHP/Composer builder: `composerStrictValidation` which is set to `true` by default to preserve the actual behaviour. It can now be overridden by the user.

In case of error, the process displays a message in red and stop the build.
In case of `composerStrictValidation = false;` and discrepancies between `composer.lock` and `composer.json`, it displays a warning in orange, and the build continue.
