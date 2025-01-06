From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Mon, 06 Jan 2025 15:06:21 +0000
Message-ID: <371189.c2573302968@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2573302968
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason why the number of jobs was the same was because the `chromium/common.nix` builder runs the ninja targets sequentially, and I only saw the main target's job count (because that was the first in the list).

Now that I changed the ordering, the `node_headers.tar.gz` file gets generated before the main `electron:electron_dist_zip` begins
