From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Tue, 20 May 2025 18:07:29 +0000
Message-ID: <409110.c2895375253@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2895375253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My reading of the code in `pkgs/build-support/fetchurl/builder.sh` says that the first mirror which works will be used. So when removing mirrors, we're exposing a mirror which previously wasn't used to use.

I guess I don’t really understand. We have multiple mirrors in the first place based on the idea that connections to one of the earlier ones might fail, so I don’t think “previously wasn’t used” is strictly correct.

Bu this worry only applies to cases where we’re deleting ones other than the first mirror, right? In that case, are you worried about accidental broken links, or supply chain attacks? Everything pins a `hash` – are you worried about things we have hashes based on mirrors previously returning incorrect data, or are you worried about the newly canonical mirrors returning incorrect hashes? (I’m not really sure what the latter would mean conceptually given that I’ve tried to prefer the most upstream canonical URLs.)
