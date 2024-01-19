From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "top-level: use callPackages where inheriting packages"
Date: Fri, 19 Jan 2024 08:28:31 +0000
Message-ID: <281932.c1899968072@nixpkgs.nixlore.dev>
In-Reply-To: <281932@nixpkgs.nixlore.dev>
References: <281932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281932#issuecomment-1899968072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you revert everything? Someone already dug up which packages would need this removed and which don't and where my oversight was im the initial change.

Also one hour is not enough time to react. I would have created a fix for this now which wouldn't have broken other uses.

Now I must create a PR with everything except the Citrix, netbox and plik or otherwise my config won't evaluate and I cannot fix it in my config....

> Do you have more details about the use case for callPackages? Maybe there's a way both use cases can be supported.

I think it always needs to be used when callPackage isn't used in an attrSet and is is inherited. After I found the third package which didn't use this correct, I just converted all of them at once in the knowledge that it would just work and that ofborg would complain if it wouldn't.
