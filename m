From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: remove the dev packages information when they are not needed
Date: Fri, 01 Mar 2024 10:18:44 +0000
Message-ID: <292508.c1972912349@nixpkgs.nixlore.dev>
In-Reply-To: <292508@nixpkgs.nixlore.dev>
References: <292508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292508#issuecomment-1972912349
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I have concerns with this:

1. In case of an existing `composer.lock` in the repository, what's the behavior when setting this variable?
2. When a `composer.json` doesn't have a `require-dev` field, this is going to add an empty field. Can we prevent that?
3. I firmly believe that this issue should be fixed by us. We need to build the `composer.lock` with `php81`, see the corresponding PR: https://github.com/NixOS/nixpkgs/pull/292513
