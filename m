From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Wed, 03 Jul 2024 14:01:10 +0000
Message-ID: <261736.c2206175717@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#issuecomment-2206175717
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long silence, finally had a moment to poke at this again. Now the package is up to date with the latest upstream release and both clinfo and hashcat seem to be happy with it OOTB.

@xddxdd I've incorporated the changes from your gist and credited you with the same author line you've been using in your nur repo -- let me know if you'd prefer something different.

I've also enabled building the experimental remote backend, since it does not require additional dependencies (except optionally rdma-core, but that is an exercise for another time) and it only gets loaded if explicitly configured with environment variables at runtime. In other words, unless you know how to configure the remote backend and manually do that, you should never notice its existence.

The Vulkan and CUDA backends would be interesting to enable in the future, but those probably should get package level flags since they are bound to increase the closure size by a fair amount.
