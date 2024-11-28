From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Thu, 28 Nov 2024 11:03:03 +0000
Message-ID: <359621.c2505846359@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2505846359
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On linux my system it builds, and tests pass, however for whatever reason the builder exists with 129 status code, and there is no other error in the logs...
> 
> This was already raised: https://discourse.nixos.org/t/getting-build-error-from-nix-build-although-theres-no-error/54561/2 by @TornaxO7

![peepoYes](https://github.com/user-attachments/assets/91196d7f-630c-4254-ae60-7c1dcc561c18)

Here's what I've found (yet):
1. It starts to fail when it reached this test:
```
rio> test sugarloaf/src/font/loader/mod.rs - font::loader::Database::with_face_data (line 397) ... ignored
```
2. During the execution of this test, my memory consumption increased non-stop. I assume that the process got killed then afterwards which returned to the exit code 129.

Would be awesome if someone else has got an idea how to fix that because damn... this error is pretty annoying
![cat_rage](https://github.com/user-attachments/assets/bc6ef5af-f850-41b9-bd3c-6348076fc4eb)

and the fix would also fix the nix-flake in the repo of rio!
