From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr: avoid fetch-deps in updateScript
Date: Tue, 03 Sep 2024 12:26:58 +0000
Message-ID: <339220.r2277289017@nixpkgs.nixlore.dev>
In-Reply-To: <339220@nixpkgs.nixlore.dev>
References: <339220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339220#pullrequestreview-2277289017
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think I like this idea.  It makes the package much more of an outlier in terms of how it interacts with the dotnet infrastructure, and will be difficult to maintain.

I think what you're seeing with the timings is just the fact that by default, fetch-deps restores for all supported RIDs, and with your custom fetcher, it's only using one.

If that's not the case, I'd like to investigate the performance problem.
