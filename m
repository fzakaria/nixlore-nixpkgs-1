From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steampipe
Date: Tue, 26 Mar 2024 09:01:43 +0000
Message-ID: <299117.c2019871049@nixpkgs.nixlore.dev>
In-Reply-To: <299117@nixpkgs.nixlore.dev>
References: <299117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299117#issuecomment-2019871049
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem happened to the `hugo` package last week: https://github.com/NixOS/nixpkgs/pull/296555

They merged the r-ryantm auto-update PR for hugo package, and then the build fails on Hydra with an invalid `vendorHash`.

Explaination:
1. `go` has been updated to `go_1_22` (2 weeks ago) targeting the `staging` branch: https://github.com/NixOS/nixpkgs/pull/290212

2. r-ryantm opened the auto-update PR for `steampipe` package compiled with `go_1_21`: https://github.com/NixOS/nixpkgs/pull/296908

3. Then the staging-next PR was merged with `go_1_22` as default: https://github.com/NixOS/nixpkgs/pull/295458

4. And the steampipe auto-update PR was merged with an outdated `vendorHash` because Go has been upgraded to 1.22 and the `vendorHash` being outdated.
