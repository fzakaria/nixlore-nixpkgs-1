From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `arrow-cpp` build failure on x86_64-linux as of `fb15daf1`
Date: Thu, 01 Feb 2024 04:07:09 +0000
Message-ID: <284878.c1920467334@nixpkgs.nixlore.dev>
In-Reply-To: <284878@nixpkgs.nixlore.dev>
References: <284878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284878#issuecomment-1920467334
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen this before! It seems that something impure / non-reproducible is happening and the test fails sporadically. Have you tried a rebuild? Maybe the failure would just go away...

> odd... last change to arrow-cpp appears to be 2 months old: [e3cef0f](https://github.com/NixOS/nixpkgs/commit/e3cef0f03624dcd2c029318d6043c69f689aa3d9)
> 
> it's been building fine as recently as 2 weeks ago: [5c44c87](https://github.com/NixOS/nixpkgs/commit/5c44c87c8d269ad970a1b8ea8c09e17ec28ddb0d)

I noticed a failure in hydra precise like this one during the last staging-next merge but was unable to reproduce it. The failure miraculously goes away after a hydra re-run (so now you don't see the failure in the hydra logs).
