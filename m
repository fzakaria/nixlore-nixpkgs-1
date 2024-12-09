From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Mon, 09 Dec 2024 17:35:58 +0000
Message-ID: <359145.c2528842047@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2528842047
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be coming from case-insensivity of the underlying file systems. I am not sure that it would be a problem to do
```
  cargoHash =
    if stdenv.system == "x86_64-linux" then
      "sha256-bk5993v0wn/emzJKvxaPBYjqCmP0BpOuFMga7ZOyqXg="
    else
      "sha256-o3Y37W6d2kVI6zsyrOZ8UJXehhDVeFYE+BZPiMq3ArY=";
```
(probably by testing on more platforms than that).
