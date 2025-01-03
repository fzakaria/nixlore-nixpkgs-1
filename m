From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 15:34:45 +0000
Message-ID: <370448.c2569414555@nixpkgs.nixlore.dev>
In-Reply-To: <370448@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448#issuecomment-2569414555
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested it locally. You can add the patches like this and the compile error goes away:
```
              (fetchpatch {
                url = "https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd.patch";
                hash = "sha256-3atm1NGsMI4KEct2xakRG6EasRpF6YRI4raoVYxBV4g=";
              })
              (fetchpatch {
                url = "https://gitlab.onelab.info/gmsh/gmsh/-/commit/018fbf28dcb1981bdee8e76a79462610389d3b26.patch";
                hash = "sha256-Yg4Vcm6VrYwZgwKs/ZMefyojLJCNz/ZVNY3xYoBGO2Y=";
              })
```
