From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: fix build on Darwin
Date: Sun, 04 May 2025 15:35:56 +0000
Message-ID: <403523.c2849281266@nixpkgs.nixlore.dev>
In-Reply-To: <403523@nixpkgs.nixlore.dev>
References: <403523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403523#issuecomment-2849281266
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fix also made it into uCsim upstream as <https://github.com/danieldrotos/ucsim/commit/8af2ccfa36e3d665929ec5fef51761b62e9e71f2>. I can apply that as a patch if you'd prefer using the official fix, but there are a couple of complications - I have to make it apply to the correct subdirectory, and remove an unrelated change that somehow made it into that commit and keeps the diff from applying properly.
```nix
{ # ...
  patches = [(fetchpatch {
    name = "0001-PATCH-patch-for-3848.patch";
    url = "https://github.com/danieldrotos/ucsim/commit/8af2ccfa36e3d665929ec5fef51761b62e9e71f2.patch";
    decode = ''filterdiff -x '*/aliases.h' --strip=1 --addoldprefix=a/sim/ucsim/ --addnewprefix=b/sim/ucsim/'';
    hash = "sha256-f+udnsOch4ylQ3TUO3nFzpQP0Qfgjz++cCit3WgBkCY=";
  })];
}
```
Or I can leave it as the current `postPatch` command. Thoughts?
