From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: migrate to `finalAttrs`
Date: Thu, 06 Mar 2025 03:48:41 +0000
Message-ID: <387439.c2702724085@nixpkgs.nixlore.dev>
In-Reply-To: <387439@nixpkgs.nixlore.dev>
References: <387439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387439#issuecomment-2702724085
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can understand the motivation for replacing `rec` with `finalAttrs`. Is it also desirable to change from the current `let-in` style?
> 
> I don't know the details of the background. I just found #293452 and #194475. The issues seem to be under discussion.

Using `rec` or `let-in` means that self-references won’t update if an attribute is overridden, which can lead to mismatches. With `finalAttrs` (recursive fixed-point), when you override something like `version`, every reference that uses it (such as in `tag` or `changelog`) updates automatically. This keeps everything consistent without needing manual overrides for each attribute.
