From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 16:13:59 +0000
Message-ID: <306616.c2132274406@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2132274406
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
> Formatting of single packages is discouragrd as it creates lots of noise. Please wait for an organized effort.

I agree, but in this particular case I think it makes sense. The nix file was like this:

```
let 
  # ...
  openjdk = mkDerivation {...};
in
openjdk
```
and this PR updates it to 

```
let 
  # ...
in
openjdk = mkDerivation (finalAttrs: {...})
```
only with that change, the diff is already quite noisy, so I took that opportunity to reformat it. Even without reformatting it with `nixfmt`, it makes sense to split the PR into two commits to make the real changes clear. That said, we could still meld both commits into one before merging into the master branch.
