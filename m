From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 08:49:03 +0000
Message-ID: <308138.c2088168174@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088168174
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon yet further inspection and noticing the ofborg failures I found that the addition of the "patch" version attr was half baked. Not all branches had this attribute, so I filled it in with 0 in the default case. You may wish to fix this in the update.py script instead. Moreover, to distinguish the various branches (release/14.0.0 vs releng/14.0) I added the branch disposition to the end of the version string (14.0.0-RELEASE vs 14.0.0-RELEASE-p6).
