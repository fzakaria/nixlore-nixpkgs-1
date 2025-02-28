From: "classic-ally" <classic-ally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add multiple URLs for fetching SDK
Date: Fri, 28 Feb 2025 20:45:59 +0000
Message-ID: <385650.c2691517233@nixpkgs.nixlore.dev>
In-Reply-To: <385650@nixpkgs.nixlore.dev>
References: <385650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385650#issuecomment-2691517233
X-GitHub-Login: classic-ally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omission of the `apple-sdk_14` and `apple-sdk_15` extra URLs was my mistake, I only added URLs for builds that were down as of the time of commit. They have been added now.

I think hitting Apple CDN first makes more sense for both reducing costs incurred by a community project and performance; just in adding the extra Wayback URL for SDK 15, there was significant latency before the Wayback Machine URL started downloading, whereas the Apple CDN is quite fast. Since it is usually only Hydra hitting these links, I imagine they are slow to serve/not cached (especially the link for SDK 15 which had not been in the `versions.json` previously). Hence, I have swapped the Apple URL to be the first in the list.

In my testing with the previous commit, where the Wayback URL was the first one attempted, `fetchurl` always attempted this URL first, and after 3 unsuccessful attempts to `curl`, started to fetch the Apple CDN link. It certainly seems to handle the failure gracefully and not randomly select from the list, although I have not dug into it either, so this shouldn't be a problem for if the Apple CDN delists the package.

And yes @emilazy it is due to me not having substitutes enabled :)
