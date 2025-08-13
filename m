From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Wed, 13 Aug 2025 09:09:52 +0000
Message-ID: <347353.c3182883883@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-3182883883
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347353`
Commit: `e95e49ce7ef4b0ab9018554cf272e4990eeb7bde`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- documenso

  :white_check_mark: 4 packages built:

- ghostfolio
- linkwarden
- pingvin-share.backend
- prisma

---

Error logs: `x86_64-linux`

documenso
<pre>
./pages/api/documents/[id]/send.ts:45:29
Type error: Parameter 'recipient' implicitly has an 'any' type.

  43 |
  44 |   let sentRequests = 0;
> 45 |   recipients.forEach(async (recipient) => {
     |                             ^
  46 |     await sendSigningRequest(recipient, document, user).catch((err) => {
  47 |       console.log(err);
  48 |       return res.status(502).end("Coud not send request for signing.");
info  - Linting and checking validity of types ...
ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
