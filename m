From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jupyter updates 2024-09-01
Date: Tue, 03 Sep 2024 03:33:16 +0000
Message-ID: <338730.c2325543234@nixpkgs.nixlore.dev>
In-Reply-To: <338730@nixpkgs.nixlore.dev>
References: <338730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338730#issuecomment-2325543234
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root causes of the build issues on Darwin aarch64 (14.6.1 -- current):
1. `nbconflux`  (Fixed: #340615) 
2. `rtree` fails with in finder.py `OSError: Could not load libspatialindex_c library`. This smells like a darwin-specific issue.
3. `fastapi 0.112.0` (No longer an issue as of 8-Sept-24)
4. `qcodes-contrib-drivers` (PR: #340573)
6. In `pdf-plumber 0.11.1`  (Fixed  #339639)
7. In `awkward`, (Fixed: #339613)
8. And `swigfaiss` (inside `faiss`) fails to build #340842 

I hope this distillation is useful.
