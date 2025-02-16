From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Sun, 16 Feb 2025 11:32:01 +0000
Message-ID: <370869.c2661388106@nixpkgs.nixlore.dev>
In-Reply-To: <370869@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#issuecomment-2661388106
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a sane way that `writableTmpDirAsHomeHook` could be configured to only affect certain phases?

E.g. if I wanted a writable HOME for the build phase, but still wanted to use `/homeless-shelter` for other phases.

Or a better example, if I only wanted the check phase to be affected, effectively:

```nix
preCheck = ''
  export HOME="$NIX_BUILD_TOP/.home"
'';
postCheck = ''
  export HOME=/homeless-shelter
'';
```
