From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 14 Aug 2024 15:31:12 +0000
Message-ID: <318614.c2289122259@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2289122259
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It used to be passed as a single string, but now it gets expanded to an argument list.

Most peculiar, I'm surprised this used to work because this does not seem to be a `__structuredAttrs` derivation yet it sets `*Array` as a nix variable... 

EDIT: it probably worked because `*Array` was used with `"${...[@]}"` unconditionally of it being an actual array, so maybe bash saw it as "a single element-array that wasn't declared as an array" or something - I'm not a bash expert, but I think we should simply enable `__structuredAttrs`:)
