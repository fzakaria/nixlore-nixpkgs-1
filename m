From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4-mono
Date: Mon, 11 Nov 2024 20:22:30 +0000
Message-ID: <355073.c2468961331@nixpkgs.nixlore.dev>
In-Reply-To: <355073@nixpkgs.nixlore.dev>
References: <355073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355073#issuecomment-2468961331
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a low memory + low cores issue. LTO can require huge amount of RAM, especially if it's a big package. 

```nix
requiredSystemFeatures = [ "big-parallel" ];
```
Setting this should fix it by allocating higher amount of cores in Hydra.
