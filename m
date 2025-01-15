From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Wed, 15 Jan 2025 18:50:06 +0000
Message-ID: <373692.c2593702413@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2593702413
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm Arian's coworker also investigating this) 

It may or may not be worse because of using s3 binary caches rather than https as substituters, but regardless, this bug nearly ground our deploy pipeline to a standstill. I had a count of at least 105 crashes over two days. We've applied the patch locally just for Nix and aws-sdk-cpp to fix our outage, but this bug sticking around will probably make some more people with large deployments cry who don't know about this bug yet. Nonetheless I understand the constraints in the staging timelines and I know they're not very flexible.
