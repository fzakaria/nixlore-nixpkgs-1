From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 14:24:50 +0000
Message-ID: <281331.rc1709628122@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1709625151@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1709625151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709628122
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -101,6 +106,122 @@ def __exit__(self, *_: Any) -> None:
> [...]
> +                del self.vlans[idx]
> +            # add new vlans
> +            old_nrs = [vlan.nr for vlan in self.vlans]
> +            for nr in nrs:
> +                if nr not in old_nrs:
> +                    self.vlans.append(VLan(nr, tmp_dir, self.logger))
> +
> +        # if the test script has already been run we can't post-hoc modify the actions, but we can at least update the script

Does this mean `test_script()` in the repl will launch the new script?
