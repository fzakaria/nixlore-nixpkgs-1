From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Wed, 13 Aug 2025 11:04:01 +0000
Message-ID: <391544.c3183335074@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-3183335074
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think considering performance this PR should be acceptable.
+6% live heap, +3% thunks for a nixos evaluation are not shocking for a change that adds this structure. Also note that this PR doesn't add these numbers right now. ("only" +3% Heap, +1.5% Thunks) It would be quick forecast that i did, what would happen if we are done with the migration of all basic types without further optimizing.

The most important concern before merging right now would be to make sure we keep compatibility to the 2 possible combinations to older v1 versions that will still continue beeing used for a bit of a time.

what do you think @roberth @infinisil  ?

Also check out the PR description where i described how these numbers are obtained an should be reproducible (except GC, CPU stats) on other systems.
