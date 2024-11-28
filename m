From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meilisearch: missing language tokenization support
Date: Thu, 28 Nov 2024 05:40:23 +0000
Message-ID: <359684.c2505301700@nixpkgs.nixlore.dev>
In-Reply-To: <359684@nixpkgs.nixlore.dev>
References: <359684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359684#issuecomment-2505301700
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could potentially patch the source for the dependencies after the vendoring has been done. You can download the required in a fixed output derivation just like the package you pointed. Then before the build, patch the build.rs file to not download anything.
Let me know if anything doesnt make sense.
There is potentially some pain involved in the process.
I personally wouldnt be opposed to building meilisearch by default with all features except the mini dashboard.
(For admin handling, we could potentially rely on meilisearch-ui which is another package)
