From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: issue warnings when mozilla location service is set
Date: Wed, 14 Aug 2024 01:53:29 +0000
Message-ID: <325430.r2236981376@nixpkgs.nixlore.dev>
In-Reply-To: <325430@nixpkgs.nixlore.dev>
References: <325430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325430#pullrequestreview-2236981376
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for addressing this @tylerjl.

My suggestions are to:
1. Make the warning conditional on `(enableWifi || enable3G)`.
2. Consider removing the default value of `geoProviderUrl`, and changing default settings of `enableWifi` and `enable3G`.
3. The same treatment is required for `submissionUrl` (conditional on `submitData`), because this is also MLS.

Cheers

Reviewed-by: rvl <rvl@users.noreply.github.com>
