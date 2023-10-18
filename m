From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:41:15 +0000
Message-ID: <261800.rc1363652360@nixpkgs.nixlore.dev>
In-Reply-To: <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev> <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#discussion_r1363652360
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/auto-merge-abort.yml b/.github/workflows/auto-merge-abort.yml
> @@ -0,0 +1,27 @@
> +# This action aborts auto-merging by removing the label
> +# when changes are pushed.

I'm worried about TOCTOU problems here - it seems hard to "prove" for sure that they don't exist with how this is currently architectured. If you're confident that this implementation doesn't have TOCTOU problems, I'd thoroughly document it somewhere.
