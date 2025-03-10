From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: useFetchCargoVendor
Date: Mon, 10 Mar 2025 15:44:03 +0000
Message-ID: <388720.c2711033721@nixpkgs.nixlore.dev>
In-Reply-To: <388720@nixpkgs.nixlore.dev>
References: <388720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388720#issuecomment-2711033721
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for fixing it...
>
> i saw the warning when merging fedistar, but it never broke _eval_ for me. is that some nix flag or impurity, or something i should do differently when merging rust packages next time?
>
> ```
> $ nix-build --builders '' -A fedistar
> evaluation warning: rustPlatform.fetchCargoTarball is deprecated in favor of rustPlatform.fetchCargoVendor.
>                     If you are using buildRustPackage, try setting useFetchCargoVendor = true and regenerating cargoHash.
>                     See the 25.05 release notes for more information.
> /nix/store/vwypk347acs6jngbhfiai7iw5rljqq1k-fedistar-1.11.0
> $ git show
> commit 79bd76304cc84c038e844c1034771315c68ca5d1 (HEAD)
> Merge: 0611e68f8e2c 7d568727cf97
> Author: Colin <colin@uninsane.org>
> Date:   2025-03-10 15:10:35 +0000
> 
>     fedistar: init at 1.11.0 (#366043)
> ```
Looks like the eval CI aborts on eval warnings, so actual eval was fine. It was just the CI checks failing. Looked like another PR earlier in the day did a similar thing (introduced a warning that aborted CI)
