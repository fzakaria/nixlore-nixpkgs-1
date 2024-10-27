From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: fix native-image standalone usage by wrapping Nix env variables
Date: Sun, 27 Oct 2024 12:33:44 +0000
Message-ID: <351494.c2439998189@nixpkgs.nixlore.dev>
In-Reply-To: <351494@nixpkgs.nixlore.dev>
References: <351494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351494#issuecomment-2439998189
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the previous solution was to basically bring all environment variables inside the builder environment: https://github.com/NixOS/nixpkgs/pull/282901. The justification we had at the time was because we don't actually know which environment variables are important or not, so extracting them from the environment variable, while a ugly solution works fine and should be reproducible (since we know all environment variables at eval/build time).

But I think this solution in the end is the thing we actually need: manually add the necessary variables to an allow list. If we broke something we can add later, but this will allow us to build a more robust build environment in the future.
