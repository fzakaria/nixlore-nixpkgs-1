From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: cannot override default policies
Date: Sun, 20 Apr 2025 04:09:48 +0000
Message-ID: <400250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400250
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Currently, the `firefox` package has an `extraPolicies` option which allows one to change the policies. With `librewolf` however, there is no way to do so. Adding the same option to `librewolf` might allow us to solve https://github.com/nix-community/home-manager/issues/6852.~~ It looks like I've misunderstood the issue. I have mistaken `librewolf-unwrapped` for `librewolf`.

So the `librewolf` package uses the same wrapper as `firefox` and does provide the `extraPolicies` option.

However, for `librewolf`, the generated `policies.json` has a lot of options already defined in it (even with no changes to `extraPolicies`), contrary to `firefox` which has only one. And those options are impossible to override. So referring to the package as:

```nix
(librewolf.override {
  extraPolicies = {
    "NoDefaultBookmarks" = false;
    "Test" = "Test value";
  };
})
```

will result in a [`policies.json`](https://github.com/user-attachments/files/19823906/policies.json) which has `NoDefaultBookmarks` set to `true` (as per LibreWolf's defaults, ignoring my override) but does have `Test` set to `"Test value"`.

It still holds that solving this issue might allow us to fix https://github.com/nix-community/home-manager/issues/6852.

@squalus @DominicWrege @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400250
