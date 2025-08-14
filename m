From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 14 Aug 2025 15:56:35 +0000
Message-ID: <391544.c3188971936@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-3188971936
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still worried about `check` or `headError` not being called as is needed.
- It wasn't part of our original draft implementation
- The test suite needs to cover multiple combinations in a Cartesian product of
  - outer call is
    - v1
    - v2
  - outer type is
    - attrsOf
    - listOf
    - submodule
    - ...
  - inner type supports
    - v1
    - both

I can't easily tell whether that's all covered
