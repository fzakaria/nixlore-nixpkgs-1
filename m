From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: non-deterministic java apps
Date: Mon, 11 Mar 2024 15:03:53 +0000
Message-ID: <278518.c1988656490@nixpkgs.nixlore.dev>
In-Reply-To: <278518@nixpkgs.nixlore.dev>
References: <278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278518#issuecomment-1988656490
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be helpful to have a tool to detect common pitfalls in making Java packages deterministic. For example, we could find all jar files in the outputs and inspect them for timestamps that suggest non-determinism. We could then cause that build to fail unless some sort of "allowNondetermism = true" flag is set. This could be a setuphook but at some point we may want a `buildJavaPackage` builder that just applies common-sense things like this and can be easily documented.
