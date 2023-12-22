From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda-samples: migrate from deprecated cudatoolkit, respect cudaFlags, unbreak with cuda12
Date: Fri, 22 Dec 2023 03:13:15 +0000
Message-ID: <275709.c1867180885@nixpkgs.nixlore.dev>
In-Reply-To: <275709@nixpkgs.nixlore.dev>
References: <275709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275709#issuecomment-1867180885
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is actually pretty hard, they're using recursive make, and after a few levels of recursion they sometimes invoke cmake with non-overridable flags, after which they recurse even further
