From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Thu, 07 Dec 2023 19:32:44 +0000
Message-ID: <267434.c1845980838@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1845980838
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, there are more issues than the ones you mentioned with the bundled git binary.

I noticed an issue with SSL (there is a ssl directory in the original bundled `git`, which is missing in the one from nixpkgs) as well as an issue with configuration resolving. I’m using conditional includes and noticed that they are not picked up with the patch bundled `git`.

For these reasons, I think this feature should live outside the raw package update, which is very simple as it just updates the version and checksums.
