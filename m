From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:59:41 +0000
Message-ID: <343376.c2364985234@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2364985234
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because this software is not a library. 
The other tools either have downstream packages that use them as libraries, or unfortunately have historically existed in python-modules.
In general, python modules require more maintenance effort than applications.
They need to support multiple python versions, and they often break when packages are updated or block the update itself because it is not possible to override dependent packages.
Applications, on the other hand, are free. Overriding dependencies is easy.
If you need easy access to `optional-dependencies`, just add something like `withXXX` as an argument like others.
