From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 13:39:12 +0000
Message-ID: <422380.c3036313610@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3036313610
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My instinct is that we could come up with a deterministically random order, perhaps by hashing the PR number combined with the user?[2](#user-content-fn-2-83b5b0a4974e9e46ac72a9e938c8c5d0) That way each PR essentially gets its own sorting algorithm.

This seems to work in my browser console, as a proof of concept:

```js
const pull_number = 1234
const user = { id: 9876 }

const hash = Array.from(
    new Uint8Array(
      await crypto.subtle.digest("SHA-1", new Uint32Array([
        pull_number,
        user.id
      ]))
    )
  )
  .map((b) => b.toString(16).padStart(2, "0"))
  .join("")
```

It is important that the `data` passed to [`digest`](https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/digest) can store big enough numbers to fit user IDs and pull request numbers. 8-bits is 0-255, 16-bits is 0-65,535, 32-bits is 0-4,294,967,295. We've already exceeded the 16-bit limit, as _this_ is PR 422,380...

The output _is_ fine as an 8-bit byte array, because we want to convert it into a hex string. We could also sum up the hash bytes, to reduce them to a number. But since JS uses doubles this would loose precision. Precision is probably not important for our use-case of shuffling a list of users, though.

> would it be complicated to generate randomly the 10 reviewers selected, using the PR number as a random seed ?

Depends what you mean by random. If it is truly random then we would select different reviewers each time we check the PR. If the list is sorted _and_ we have a deterministic random selection based on the PR number, that should be fine.

IDK whether it'd be better or worse than my suggestion of sorting users by a hash.
