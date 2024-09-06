From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primme: init at 3.3-pre
Date: Fri, 06 Sep 2024 15:12:07 +0000
Message-ID: <340062.rc1747282992@nixpkgs.nixlore.dev>
In-Reply-To: <340062.rc1747247495@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev> <340062.rc1747247495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062#discussion_r1747282992
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primme/default.nix b/pkgs/development/python-modules/primme/default.nix

@Aleksanaa agreed, but the upstream package hardcodes all the C sources when building the Python package (see https://github.com/primme/primme/blob/5dd94e36cfaaccf524d02d495f72b992609e59fb/Python/setup.py#L59). It means that the package has to be compiled twice via completely independent paths (Make vs. pip). I don't think there's much benefit in merging the two packages, and it will just complicate the logic. What do you think?
