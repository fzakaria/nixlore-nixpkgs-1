From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-sdk: Include man pages starting from version 15
Date: Thu, 22 May 2025 18:00:41 +0000
Message-ID: <408480.c2902103606@nixpkgs.nixlore.dev>
In-Reply-To: <408480@nixpkgs.nixlore.dev>
References: <408480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408480#issuecomment-2902103606
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #409574 merged, I reworked the PR to return to determining whether the fetched SDK has man pages with `src.passthru.includeMan`. This feels cleaner to me - `fetch-sdk` is responsible for pruning the raw SDK and can potentially be overridden, and it should therefore be the source of truth of whether the man pages are actually included.
