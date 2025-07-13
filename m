From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Fall back to fullName for the license name
Date: Sun, 13 Jul 2025 12:28:39 +0000
Message-ID: <424808.c3067019246@nixpkgs.nixlore.dev>
In-Reply-To: <424808@nixpkgs.nixlore.dev>
References: <424808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424808#issuecomment-3067019246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the licence creation function in `lib/licenses.nix` always includes `shortName` but only sometimes includes `fullName`. I am not quite sure what we want the schema to be here. It does seem like we reliably set `fullName`, but it seems not great for only per‐package licences to omit the `shortName` field. Not a hard blocker though, but maybe we should have stricter checking that flags up these problems in the first place?
