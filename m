From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize on specific JDK Versions
Date: Tue, 28 May 2024 01:15:27 +0000
Message-ID: <313211.c2134194735@nixpkgs.nixlore.dev>
In-Reply-To: <313211@nixpkgs.nixlore.dev>
References: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211#issuecomment-2134194735
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tend to agree with @raboof that it's better to have individual packages use the latest JDK unless there's a specific reason not to.  (It's what I did back in e7cfa26a8684bbc1a73ccc22be0cecf39c830b58.)

> The disadvantage of this is that, once we update jdk beyond jdk21, for packages that have jdk21 as an input we can't distinguish between 'this package is on jdk21 because it doesn't work with the default jdk' and 'this package is on jdk21 because nobody bothered to update it'.

This could be addressed by creating `jdk_latest` and `jdk_latest_lts` aliases, and let packages that don't need a specific version use those, so that it's clear they want to remain on (either definition of) the latest.
