From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdslides: fails on missing reveal.js
Date: Wed, 25 Jun 2025 13:39:19 +0000
Message-ID: <419833.c3004821352@nixpkgs.nixlore.dev>
In-Reply-To: <419833@nixpkgs.nixlore.dev>
References: <419833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419833#issuecomment-3004821352
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick look into this and there seem to be multiple issues with this package:
1. We need to set `fetchSubmodules` to true and update the hash, else reveal.js and cdn-release submodules are not included in the store
2. After doing that the code starts failing because it wants to write to a directory it copied with `shutil.copytree` from the nix store (the reveal.js directory).

I'm not sure what we can do about the 2nd point. The only way I see is to patch the python code so it modifies permissions after copying.
