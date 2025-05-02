From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootQuartz64B: Fix TPL binary
Date: Fri, 02 May 2025 18:51:13 +0000
Message-ID: <402958.c2847880751@nixpkgs.nixlore.dev>
In-Reply-To: <402958@nixpkgs.nixlore.dev>
References: <402958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402958#issuecomment-2847880751
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about BL31 then? Should we also duplicate that for correctness?

To my knowledge, there is not even a build option for RK3566 available in ATF, but instead it's documented that rk3568 should be used for both. So it's intended here and thus nothing to correct.

It's different for the TPL because binary blobs exist for both. It's not documented anywhere that they are intended to be equal, at least from what I know, and there's no guarantee that it won't change. However, there is a dedicated binary for RK3566, even if it's the same as the RK3568 one, and it's confusing why it's not used. It's just that simple.
