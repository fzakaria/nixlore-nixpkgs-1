From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Tue, 10 Jun 2025 19:04:47 +0000
Message-ID: <415265.c2960317342@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2960317342
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the points of nix is to sandbox builds so that build host differences don't matter. It looks like it requires a $HOME directory [here](https://github.com/icann/icann-rdap/blob/376f1bcd4ce00d19c44aa318473491b7d78ac395/icann-rdap-cli/src/dirs/project.rs#L17-L20), so you need to add `writableTmpDirAsHomeHook` to `nativeBuildInputs`.
