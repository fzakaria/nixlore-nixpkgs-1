From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Thu, 11 Jul 2024 20:15:28 +0000
Message-ID: <326365.c2223846519@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#issuecomment-2223846519
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That make sense. However all the flags that I changed are *already* arrays (they are declared with `declare -a`). 

It sounds like the better path forward here is to introduce new `cargoBuildFlagsArray`, and update the exiting `declare -a` statements to point to the `*FlagsArray` variant instead of the ones that are suppose to be raw strings. I can go ahead and make that change if you agree with that direction.
