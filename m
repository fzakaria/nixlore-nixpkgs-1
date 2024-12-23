From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpack: add ISO C binding and top arpack-mpi attribute
Date: Mon, 23 Dec 2024 10:06:43 +0000
Message-ID: <357259.c2559354023@nixpkgs.nixlore.dev>
In-Reply-To: <357259@nixpkgs.nixlore.dev>
References: <357259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357259#issuecomment-2559354023
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/282505341 and the logs from this PR https://logs.ofborg.org/?key=nixos/nixpkgs.357259&attempt_id=19a3b55b-cc66-414d-a380-8c9dcd0456ad

it seems to add single precision api which Accelerate doesn't like so darwin needs to link with openblas.

not quite sure what the difference is before / after but looking at the unit tests run it is now running what looks like a single precision unit tests which segfaults where before this change it wasn't (only 6 tests vs 10).

we've seen this issue with other things using accelerate and single precision on darwin and the fix is simple. will have a PR up shortly.
