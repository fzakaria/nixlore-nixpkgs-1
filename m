From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: packaging fixes
Date: Wed, 11 Sep 2024 19:26:11 +0000
Message-ID: <341161.rc1755459577@nixpkgs.nixlore.dev>
In-Reply-To: <341161.patch.5db909d42723@nixpkgs.nixlore.dev>
References: <341161@nixpkgs.nixlore.dev> <341161.patch.5db909d42723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341161#discussion_r1755459577
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -52,30 +52,6 @@ let
> [...]
> -    patch: hash:
> -    fetchpatch {
> -      url = "file://${src}/llm/patches/${patch}";
> -      inherit hash;
> -      stripLen = 1;
> -      extraPrefix = "llm/llama.cpp/";
> -    };
> -

>This removes the absurd mechanism introduced to jam them into the patches attribute, along with the pointless busywork of updating the list of patches and their hashes on every release.
>
> I question the judgement of whoever allowed that code to be merged in the first place.

Hi, that's my doing. I've used `fetchpatch` since my first commit on nixpkgs (828b4dc30e4881480a793ad4821c30c7f98a1c80) in my first pr (#289108).

I previously (on my flake, before I began contributing to nixpkgs) would manually remove the unnecessary information git added to the diff, then save it in the `patch` directory next to the flake/package file, until I discovered that `fetchpatch` does similar cleaning of the patch and [switched to it in this commit](https://github.com/abysssol/ollama-flake/commit/35309298183c6380dded894c712d9507537bf06f). At that point, simply updating the hash was significantly easier that what I had been previously doing, so it didn't bother me too much (although I wasn't particularly happy with having to update the hash; it was incidental to using `fetchpatch`).

It's been a while, so I don't remember my thought process clearly, but I think the primary reason I did things this way was because it seemed more "nixy": more declarative and cleaner.

Oh no ... if [Tom is a genius](https://youtu.be/QwUPs5N9I6I) ... does this make me Tom?!? 😱
